From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] chromium: fails to launch due to out of range read (SIGILL)
Date: Sun, 15 Mar 2026 06:17:20 +0000
Message-ID: <499982.c4062355720@nixpkgs.nixlore.dev>
In-Reply-To: <499982@nixpkgs.nixlore.dev>
References: <499982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499982#issuecomment-4062355720
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Discussed on Matrix `#staging:nixos.org`)

This is a false(-ish) positive out of bounds due to Chromium being ~~(willfully?)~~ (**edit**: blame shows that this is likely not an intentional change) not even `-fstrict-flex-array=1` clean. Breakage introduced in #473648 when that's enabled by default.

https://source.chromium.org/chromium/chromium/src/+/main:base/metrics/persistent_histogram_allocator.cc;l=269-272;drc=854512ccb0f2d89203be1ec15dbea3fb4e31a326
```cpp
  // Space for the histogram name will be added during the actual allocation
  // request. This must be the last field of the structure. A zero-size array
  // or a "flexible" array would be preferred but is not (yet) valid C++.
  char name[sizeof(uint64_t)];  // Force 64-bit alignment on 32-bit builds.
```
Which blames to https://codereview.chromium.org/2490303002/patch/260001/270006

Further access trips the bounds check due to the compiler thinking the size is `8` instead of the actual allocated size https://source.chromium.org/chromium/chromium/src/+/main:base/metrics/persistent_histogram_allocator.cc;l=365-366;drc=854512ccb0f2d89203be1ec15dbea3fb4e31a326
```cpp
  PersistentHistogramData* histogram_data =
      memory_allocator_->New<PersistentHistogramData>(
          offsetof(PersistentHistogramData, name) + name.size() + 1);
  if (histogram_data) {
    UNSAFE_TODO(memcpy(histogram_data->name, name.data(), name.size()));
    UNSAFE_TODO(histogram_data->name[name.size()]) = '\0';
```
Given that the symptoms of this kind of problem is random crashes, disabling this hardening for chromium seems to be the right choice.

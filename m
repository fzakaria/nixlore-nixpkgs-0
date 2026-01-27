From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf-unwrapped-147.0-1
Date: Tue, 27 Jan 2026 16:19:51 +0000
Message-ID: <482250.c3806133782@nixpkgs.nixlore.dev>
In-Reply-To: <482250@nixpkgs.nixlore.dev>
References: <482250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482250#issuecomment-3806133782
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-posting my remarks from https://github.com/NixOS/nixpkgs/pull/480923#issuecomment-3804604919

I ended up experimenting a bit, because I really don't want librewolf to be ditched, and would like the build to also be more reliable. As others have already said, I observed that the linking stage was massive. I tried reducing the number of threads for LTO related things, but didn't really help. But what seems to have helped was to ditch the debug symbols. 

Right now this overlay has built on my machine in ~1h10mins without OOMing (only one run, but it OOMd some 5 times before with default settings). 
I didn't have time to capture all the metrics yet, so will probably have to dabble and measure a bit more later (my machine is ~1/3-1/2 the size of a big hetzner builder), but in general this doesn't seem too controversial to me for such a heavy package to not include debug symbols and related things.

```
  librewolf-unwrapped = super.librewolf-unwrapped.overrideAttrs (old: {
    configureFlags = (old.configureFlags or [ ]) ++ [
      "--disable-debug"
      "--disable-debug-symbols"
    ];
    separateDebugInfo = false;
  });
```
If we wanted to be even friendlier to hydra, we could also still limit the number of linking threads and other related settings a little bit. Better slow and steady I think.

Glad to raise a PR against the actual package if others agree with the approach.

From: "GabrielReynes" <GabrielReynes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix Vulkan ICD discovery
Date: Sun, 12 Apr 2026 14:06:04 +0000
Message-ID: <509225.c4231660739@nixpkgs.nixlore.dev>
In-Reply-To: <509225@nixpkgs.nixlore.dev>
References: <509225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509225#issuecomment-4231660739
X-GitHub-Login: GabrielReynes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch — I had `ignore-gpu-blocklist` enabled in `vivaldi://flags` and didn't account for it when testing.

I've now verified with a fresh profile (no flags): `requestAdapter()` still returns `null` without the blocklist override. So the fix is necessary but not sufficient on its own — `ignore-gpu-blocklist` may also be needed depending on the GPU/driver.

That said, the two issues are independent: without this change, Vulkan ICD discovery is broken regardless of the blocklist setting.

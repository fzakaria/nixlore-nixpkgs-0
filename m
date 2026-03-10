From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set kexec-path meson option
Date: Tue, 10 Mar 2026 23:03:39 +0000
Message-ID: <498170.c4035014166@nixpkgs.nixlore.dev>
In-Reply-To: <498170@nixpkgs.nixlore.dev>
References: <498170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498170#issuecomment-4035014166
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I think this is a regression introduced by https://github.com/systemd/systemd/commit/c3f32b941b50dea7e319dcd43f311b4504a0980b

> before this commit it would pick the path up from nativeBuildInputs but now it doesn't

I don't think this has worked before. `kexec-tools` is in buildInputs not nativeBuildInputs and thus not on PATH during the build.

kexec has probably only ever worked because of the fallback codepath of shutting down via RB_KEXEC. 

That being said I think this change looks good for me. I don't think there is a strong reason to do it but also no strong reason not do it.

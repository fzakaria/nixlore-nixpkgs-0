From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Tue, 30 Sep 2025 17:03:32 +0000
Message-ID: <446976.c3353071235@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976#issuecomment-3353071235
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, ollama vs olllama-rocm is a difference of a whopping 11.18 GiB

#444860 should drop ~half of that.

Possibly not terribly well thought out but I kinda consider setting `enableRocm`/`enableCuda` an antipattern if applied to a `pkgs` an entire home-manager or system is built atop. Makes sense for devShells.

Selecting specific services that want accel can go via `services.servicename.pkg = pkgs.pkgsRocm/Cuda.pkg;` etc and still drop the aliases.

Ending up with a different firefox because you enabled system-wide CUDA support seems more like a footgun that increases browser attack surface than a good idea.

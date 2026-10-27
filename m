From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: patchelf failures caused by 0.19.2
Date: Tue, 27 Oct 2026 02:22:21 +0000
Message-ID: <577387.c6432162079@nixpkgs.nixlore.dev>
In-Reply-To: <577387@nixpkgs.nixlore.dev>
References: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6432162079
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/patchelf/pull/672 is merged

also, another Node reproduction to add:

With nixpkgs `31f3e225826b`, patchelf 0.19.2 corrupted the official prebuilt Node 24.22.1 binary during `autoPatchelfHook` processing. Applying the source changes from upstream commit `59acc3d98b4961cfddf02090d9426ac735603218` fixed it on both `x86_64-linux` and `aarch64-linux`. The Node archives and checksums were unchanged.

https://github.com/NixOS/nixpkgs/issues/579143 reports similar symptoms with Cursor’s bundled Node.

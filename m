From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set kexec-path meson option
Date: Tue, 10 Mar 2026 18:25:21 +0000
Message-ID: <498170.c4033534544@nixpkgs.nixlore.dev>
In-Reply-To: <498170@nixpkgs.nixlore.dev>
References: <498170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498170#issuecomment-4033534544
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 You're right, that makes sense. Before systemd/systemd@c3f32b9 the meson build would probe `$PATH` with `find_program()` and pick up kexec from nativeBuildInputs. That commit removed the probing and now it just hardcodes `/usr/bin/kexec` unless the `-Dkexec-path` option is         explicitly set. The commit message even calls this out - "on Nix the paths will be totally different and need to be set through the        option anyway."                                                                                                                                                                                                                                                                       I'll update the PR description to mention this regression.

From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swanctl: fix the cert and cacert options
Date: Sat, 07 Mar 2026 06:49:08 +0000
Message-ID: <496812.c4015755470@nixpkgs.nixlore.dev>
In-Reply-To: <496812@nixpkgs.nixlore.dev>
References: <496812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496812#issuecomment-4015755470
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao No i didn't confuse both: I want to specify define the option: `connections.<conn>.local<suffix>.cert<suffix>.handle`.

For instance, if i currently set the Nix option `connections.remote.local.main.cert.tpm.handle = foo`, it is wrongly translated to `connections.remote.local_main.tpm_cert.handle = foo` while with my patch, it would be translated `connections.remote.local-main.cert-tpm.handle = foo`.

 I noticed my commit message didn't escape `<>`. It should be clearer now.

From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module-backed config file generation exposed beyond NixOS
Date: Fri, 18 Sep 2026 18:01:49 +0000
Message-ID: <564656.c5734113112@nixpkgs.nixlore.dev>
In-Reply-To: <564656@nixpkgs.nixlore.dev>
References: <564656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564656#issuecomment-5734113112
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how I fix this in wrappers, is through a config file option: https://github.com/Lassulus/wrappers/blob/main/modules/zsh/module.nix#L289 sadly this depends on pkgs right now.

But if we get https://github.com/NixOS/nix/issues/14011 into nix, we could get rid of the pkgs. dependency.

If modular services are a deferredSubModule they could be used to just generate the config file and skip expensive other parts of the specific service module.

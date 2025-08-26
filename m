From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Tue, 26 Aug 2025 17:56:32 +0000
Message-ID: <436570.c3225167751@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3225167751
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I'm reading, the consensus seems to be that a) yes, this is an issue and support should be provided for both Nix and Lix, and b) a wrapper/external tool would be a good way to provide this functionality (I'm thinking of the name `pkgs.nixpkgs-hash`).

My ideas for the wrapper would just be to leverage `nix-hash` internally and provide some extremely simple arguments such as `--path` and `--file` from the script. These will internally decide what flags to use on `nix-hash`, and in the case where `nix-hash` isn't sufficient, it'll try to make use of `nix hash` with the appropriate experimental features enabled _and_ compatibility checks for Lix (should the subcommands diverge further than upstream going forward).

> I think I now agree with you that using the ambient Nix is the only way to go

Could you clarify what you mean by ambient here? Does ambient = using the locally installed Nix?

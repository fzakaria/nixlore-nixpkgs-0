From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Thu, 16 Oct 2025 11:14:28 +0000
Message-ID: <452057.c3410364322@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3410364322
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just ran in the same issue and might be able to give additional information.
> 
> when i run a `nix derivation show` on the store mentioned in the first error (error: builder for '/nix/store/xxx-nvidia-x11-570.153.02-6.17.1.drv' failed with exit code 2) i get the information on missing experimental feature "nix command". thing is, i can't add that experimental feature anymore, as i need to do a rebuild-switch to get it active. and build fails because of nvidia-drm, which again needs "nix command"... kinda running in circles

you need to add it in your nix command features with flags ` --experimental-features 'nix-command flakes'` and it should work.

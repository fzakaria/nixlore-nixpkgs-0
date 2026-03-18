From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Wed, 18 Mar 2026 22:36:41 +0000
Message-ID: <496820.c4086007393@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4086007393
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've distilled [a MWE from the diff you provided](https://codeberg.org/aniva/nixos-examples/src/commit/dea7d3a55a1e7df66ffd0a4f20a4fc3b499ef7d4/test/openbao.nix) and it doesn't work because
> > ```
> > dial unix /run/openbao/openbao.sock: connect: permission denied
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > I don't think the runtime directory should have permission 0755. It should only be something like 0750.
> 
> ```diff
> diff --git a/test/openbao.nix b/test/openbao.nix
> index a7ec746..af0dea4 100644
> --- a/test/openbao.nix
> +++ b/test/openbao.nix
> @@ -24,7 +24,7 @@ in {
>              User = "openbao";
>              Group = "openbao";
>              #DynamicUser = lib.mkForce false;
> -            RuntimeDirectoryMode = lib.mkForce "0770";
> +            RuntimeDirectoryMode = lib.mkForce "0755";
>              UMask = lib.mkForce "0007";
>              PrivateUsers = lib.mkForce "identity";
>              SystemCallFilter = [
> ```
> 
> ```
> $ git log --oneline -1
> dea7d3a (HEAD -> test/openbao, origin/test/openbao) test: Add openbao mwe
> 
> $ nix build .#checks.x86_64-linux.openbao --print-out-paths
> /nix/store/sq0bs9qvchcdqkm04cj4dk9qd62pxhjz-vm-test-run-openbao
> ```

This is the problem I was talking about. I don't think runtime directory should be 0755 because it would expose the directory to users outside of the prescribed `openbao` user and `openbao` groups.

Edit: This doesn't work even if you place the caddy user in the `openbao` group.

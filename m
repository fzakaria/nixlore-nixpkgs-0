From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Wed, 09 Sep 2026 19:32:16 +0000
Message-ID: <552262.rc3972258146@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3972181806@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3972181806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3972258146
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      malix
> +      naxdy
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"

Doesn't look to work for me, so I'd say yes remove.

```
𑁱 nix build -f . omp --argstr system x86_64-darwin
error:
       … while calling the 'throw' builtin
         at /Users/adam/git/nixpkgs/lib/trivial.nix:1003:37:
         1002|   */
         1003|   throwIf = cond: msg: if cond then throw msg else x: x;
             |                                     ^
         1004|

       error: Nixpkgs 26.11 has dropped support for x86_64-darwin.

       The 26.05 stable branch still supports x86_64-darwin, and will
       receive security fixes until the end of 2026. If you use channels,
       you can switch to 26.05 as follows:

           $ sudo nix-channel --add https://nixos.org/channels/nixpkgs-26.05-darwin nixpkgs
           $ sudo nix-channel --update

       If this doesn’t work, you may need to run:

           # Lack of sudo is deliberate:
           $ nix-channel --remove nixpkgs

       If you use flakes, switch your flake input:

           inputs.nixpkgs = {
             url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
           };

       See the release notes for more information and alternatives:

         https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11
```

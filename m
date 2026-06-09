From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.zenohd: fix test flakiness by adding QoS1 to mqtt pub
Date: Tue, 09 Jun 2026 20:44:35 +0000
Message-ID: <530054.rc3383731838@nixpkgs.nixlore.dev>
In-Reply-To: <530054.patch.7aec9083481b@nixpkgs.nixlore.dev>
References: <530054@nixpkgs.nixlore.dev> <530054.patch.7aec9083481b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530054#discussion_r3383731838
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zenohd.nix b/nixos/tests/zenohd.nix
> @@ -4,7 +4,7 @@
>    name = "zenohd";
>    meta.maintainers = [ lib.maintainers.markuskowa ];
>  
> -  nodes = {
> +  containers = {

```suggestion
  nodes = {
```
Please leave it as VM. This makes it harder to debug. Container tests require extra builder capabilities and root rights to run interactively.

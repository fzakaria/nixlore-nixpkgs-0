From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Wed, 23 Sep 2026 23:20:26 +0000
Message-ID: <566282.rc4088258922@nixpkgs.nixlore.dev>
In-Reply-To: <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4088258922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
> @@ -38,6 +38,12 @@ let
>      ;
>  in
>  {
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "services" "parsedmarc" "provision" "elasticsearch" ]

Is this a drop-in replacement? We can use mkRenamedOptionModule in that case.

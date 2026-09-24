From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Thu, 24 Sep 2026 10:23:24 +0000
Message-ID: <566282.rc4092502644@nixpkgs.nixlore.dev>
In-Reply-To: <566282.rc4088258922@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.rc4088258922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4092502644
X-GitHub-Login: talyz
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

Well, it's a compatible alternative, but it doesn't read its data from the same path, so if the user wishes to migrate the old reports from elasticsearch, that would have to be done manually. In this case, I don't think migration is all that important. Regardless, it's probably nice to get a proper heads-up, not just a warning flickering by.

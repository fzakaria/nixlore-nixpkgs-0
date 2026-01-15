From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] keycloak.plugins: add new plugins from extensions page
Date: Thu, 15 Jan 2026 22:56:46 +0000
Message-ID: <480442.rc2696250787@nixpkgs.nixlore.dev>
In-Reply-To: <480442.patch.781bcf372b51@nixpkgs.nixlore.dev>
References: <480442@nixpkgs.nixlore.dev> <480442.patch.781bcf372b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480442#discussion_r2696250787
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-sms-authenticator/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    in
> +    mvnHashes.${stdenv.hostPlatform.system}
> +      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 sms-authenticator/target/netzbegruenung.sms-authenticator-v${version}.jar \
> +      $out/share/java/keycloak/keycloak-2fa-sms-authenticator.jar

I thought we simply put the jar into $out for the rest of the plugins?

From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Sat, 09 Aug 2025 11:22:52 +0000
Message-ID: <431976.rc2264673347@nixpkgs.nixlore.dev>
In-Reply-To: <431976.r3102926186@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev> <431976.r3102926186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#discussion_r2264673347
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbird/profilemanager-panic-fix.patch b/pkgs/by-name/ne/netbird/profilemanager-panic-fix.patch
> @@ -0,0 +1,84 @@
> [...]
> +--- a/client/cmd/service.go
> ++++ b/client/cmd/service.go
> +@@ -47,7 +47,7 @@ func init() {
> + 	rootCmd.PersistentFlags().StringVarP(&serviceName, "service", "s", defaultServiceName, "Netbird system service name")
> + 	serviceEnvDesc := `Sets extra environment variables for the service. ` +
> + 		`You can specify a comma-separated list of KEY=VALUE pairs. ` +
> +-		`E.g. --service-env LOG_LEVEL=debug,CUSTOM_VAR=value`
> ++		`E.g. --service-env NB_LOG_LEVEL=debug,CUSTOM_VAR=value`

Is that a mistake, or are you renaming the LOG_LEVEL variable deliberately? It doesn't seem related to the patches purpose on first glance?

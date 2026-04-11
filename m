From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: add service
Date: Sat, 11 Apr 2026 07:03:59 +0000
Message-ID: <506504.rc3067721744@nixpkgs.nixlore.dev>
In-Reply-To: <506504.rc3056472454@nixpkgs.nixlore.dev>
References: <506504@nixpkgs.nixlore.dev> <506504.rc3056472454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506504#discussion_r3067721744
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/geoserver.nix b/nixos/tests/geoserver.nix
> @@ -28,51 +28,74 @@ in
> [...]
> +      machine.fail(f"{CURL_CMD_REST} {BASE_URL_SERVICE}/rest/monitor/requests.csv")
>  
> -    with running_geoserver("${geoserverWithAllExtensions}"):
> -      machine.succeed(f"{curl_cmd_rest} {base_url}/rest/imports")
> -      machine.succeed(f"{curl_cmd_rest} {base_url}/rest/monitor/requests.csv")
> +    with running_geoserver_pkg("${geoserverWithAllExtensions}"):
> +      machine.succeed(f"{CURL_CMD_REST} {BASE_URL_PKG}/rest/imports")
> +      machine.succeed(f"{CURL_CMD_REST} {BASE_URL_PKG}/rest/monitor/requests.csv")

Added. I also re-arranged the test order for clarity.

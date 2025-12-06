From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmeter: fix html generation + install check phase
Date: Sat, 06 Dec 2025 15:07:52 +0000
Message-ID: <460981.rc2594991480@nixpkgs.nixlore.dev>
In-Reply-To: <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev> <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981#discussion_r2594991480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
> @@ -20,38 +21,167 @@ stdenv.mkDerivation rec {
> [...]
>      for i in heapdump.sh mirror-server mirror-server.sh shutdown.sh stoptest.sh create-rmi-keystore.sh; do
>        mv $out/bin/$i $out/bin/jmeter-$i
>        wrapProgram $out/bin/jmeter-$i \
>          --prefix PATH : "${jre}/bin"
>      done
>  
> -    wrapProgram $out/bin/jmeter --set JAVA_HOME "${jre}"
> +    wrapProgram $out/bin/.jmeter-wrapped --set JAVA_HOME "${jre}"

We should really avoid double wrapping

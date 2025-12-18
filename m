From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 09:24:03 +0000
Message-ID: <471934.rc2630249828@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2630249828
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peerbanhelper/package.nix b/pkgs/by-name/pe/peerbanhelper/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +    cat > $out/bin/${pname} <<EOF
> +    #!/bin/sh
> +    exec ${jdk}/bin/java \\
> +      -Dpbh.usePlatformConfigLocation=true \\
> +      -Dpbh.release=nix \\
> +      \$@ \\
> +      -jar $out/share/java/${pname}.jar

The wrapper script uses $@ to pass through arguments, but this is placed between the Java system properties and the -jar flag. This is unconventional and could lead to unexpected behavior if users pass certain arguments. The standard pattern is to place user arguments after the -jar specification, like: `exec ${jdk}/bin/java -Dpbh.usePlatformConfigLocation=true -Dpbh.release=nix -jar $out/share/java/${pname}.jar "$@"`
```suggestion
    exec ${jdk}/bin/java \
      -Dpbh.usePlatformConfigLocation=true \
      -Dpbh.release=nix \
      -jar $out/share/java/${pname}.jar \
      "\$@"
```

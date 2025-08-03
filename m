From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol-cli: init at 0.17
Date: Sun, 03 Aug 2025 21:09:56 +0000
Message-ID: <430726.rc2250136972@nixpkgs.nixlore.dev>
In-Reply-To: <430726.patch.d5144089f445@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev> <430726.patch.d5144089f445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726#discussion_r2250136972
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    '';
> +    homepage = "https://openjdk.org/projects/code-tools/jol/";
> +    license = licenses.gpl2ClasspathPlus;
> +    mainProgram = "jol-cli";
> +    maintainers = with lib.maintainers; [ debling ];
> +    platforms = platforms.all;
> +    sourceProvenance = [ sourceTypes.binaryBytecode ];
> +  };

```suggestion
  meta = {
    description = "Java Object Layout (JOL)";
    longDescription = ''
      JOL (Java Object Layout) is the tiny toolbox to analyze object layout
      in JVMs. These tools are using Unsafe, JVMTI, and Serviceability Agent (SA) heavily to decode the actual object layout, footprint, and references. This makes JOL much more accurate than other tools relying on heap dumps, specification assumptions, etc.
    '';
    homepage = "https://openjdk.org/projects/code-tools/jol/";
    license = lib.licenses.gpl2ClasspathPlus;
    mainProgram = "jol-cli";
    maintainers = with lib.maintainers; [ debling ];
    platforms = lib.platforms.all;
    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
  };
```

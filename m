From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glad: init at 2.0.8
Date: Sun, 07 Jun 2026 18:29:54 +0000
Message-ID: <529172.rc3369873945@nixpkgs.nixlore.dev>
In-Reply-To: <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
References: <529172@nixpkgs.nixlore.dev> <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529172#discussion_r3369873945
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glad/package.nix b/pkgs/by-name/gl/glad/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postFixup = "wrapProgram $out/bin/glad --add-flags '--quiet'";
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Multi-Language Vulkan/GL/GLES/EGL/GLX/WGL Loader-Generator based on the official specs";
> +    homepage = "https://gen.glad.sh/";
> +    license = with lib.licenses; [

```suggestion
    license = with lib.licenses; AND [
```
since the source contains both differently licensed kinds of files, `AND` applies to the whole source

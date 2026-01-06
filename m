From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: celeste-classic
Date: Tue, 06 Jan 2026 21:00:27 +0000
Message-ID: <446150.c3716331717@nixpkgs.nixlore.dev>
In-Reply-To: <446150@nixpkgs.nixlore.dev>
References: <446150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446150#issuecomment-3716331717
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the URL is behind cloudflare. for me, it works so long as i use a browser-like User-Agent, e.g.:
```console
$ curl -H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:146.0) Gecko/20100101 Firefox/146.0' --verbose 'https://www.speedrun.com/static/resource/174ye.zip?v=f3dc98f' -o 174ye.zip
```

you could encode that into the fetchzip, like this:
```diff
diff --git a/pkgs/by-name/ce/celeste-classic/package.nix b/pkgs/by-name/ce/celeste-classic/package.nix
index 8674a1c3de5b..aa8346c74c27 100644
--- a/pkgs/by-name/ce/celeste-classic/package.nix
+++ b/pkgs/by-name/ce/celeste-classic/package.nix
@@ -16,16 +16,17 @@ stdenvNoCC.mkDerivation {
   pname = outbin;
   version = "unstable-2020-12-08";

   # From https://www.speedrun.com/celestep8/resources
   src = fetchzip {
     url = "https://www.speedrun.com/static/resource/174ye.zip?v=f3dc98f";
     hash = "sha256-GANHqKB0N905QJOLaePKWkUuPl9UlL1iqvkMMvw/CC8=";
     extension = "zip";
+    curlOptsList = [ "-H" "User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:146.0) Gecko/20100101 Firefox/146.0" ];
   };

   nativeBuildInputs = [
     autoPatchelfHook
   ];

   buildInputs = [ SDL2 ];

```

i think you could also override fetchzip (rather, fetchurl) to use `curl = curl-impersonate`? idk the details. and more importantly, idk how predictable cloudflare is -- maybe setting User-Agent like this works only for some IPs and not for others.

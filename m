From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: use cacert for the google-api-client trust store
Date: Tue, 27 Oct 2026 10:13:58 +0000
Message-ID: <576575.rc4387442716@nixpkgs.nixlore.dev>
In-Reply-To: <576575.patch.151bf33b195f@nixpkgs.nixlore.dev>
References: <576575@nixpkgs.nixlore.dev> <576575.patch.151bf33b195f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576575#discussion_r4387442716
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -210,6 +214,27 @@ let
>            cp -av lib/ $gradleLibexec
>            [ -f $gradleLibexec/lib/gradle-launcher-*.jar ] || { echo "No Gradle launcher jar found!" >&2 && exit 1; }
>  
> +          # google-api-client (GCS repositories and build cache) trusts only its bundled google.p12.
> +          # Replace it with a store made from cacert. Nothing reads google.jks.
> +          for jar in $gradleLibexec/lib/plugins/google-api-client-*.jar; do
> +            unzip -l "$jar" com/google/api/client/googleapis/google.p12 >/dev/null

❓ Instead of patching this inline, would it make sense to add https://github.com/googleapis/google-api-java-client/ as a package to nixpkgs and do the patching there?

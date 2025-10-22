From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: fix keytool path on darwin
Date: Wed, 22 Oct 2025 21:56:01 +0000
Message-ID: <454689.c3434323707@nixpkgs.nixlore.dev>
In-Reply-To: <454689@nixpkgs.nixlore.dev>
References: <454689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454689#issuecomment-3434323707
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the patch, I see certificates loaded during deps generation:

```
openapi-generator-cli> Running phase: unpackPhase
openapi-generator-cli> unpacking source archive /nix/store/gniz30gzfjigy8f5wpknqvizdxxxps0a-source
openapi-generator-cli> source root is source
openapi-generator-cli> Running phase: patchPhase
openapi-generator-cli> Running phase: updateAutotoolsGnuConfigScriptsPhase
openapi-generator-cli> Running phase: configurePhase
openapi-generator-cli> no configure script, doing nothing
openapi-generator-cli> Running phase: buildPhase
openapi-generator-cli> using /etc/ssl/certs/ca-certificates.crt as trust store
openapi-generator-cli> Certificate was added to keystore
openapi-generator-cli>
openapi-generator-cli> Warning:
openapi-generator-cli> The input uses the SHA1withRSA signature algorithm which is considered a security risk.
openapi-generator-cli> Certificate was added to keystore
openapi-generator-cli> Certificate was added to keystore
openapi-generator-cli> Certificate was added to keystore
openapi-generator-cli> Certificate was added to keystore
openapi-generator-cli> Certificate was added to keystore
openapi-generator-cli> Certificate was added to keystore
[...]
```

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-maven-package: unable to find valid certification path
Date: Thu, 21 Aug 2025 20:15:27 +0000
Message-ID: <435467.c3211949821@nixpkgs.nixlore.dev>
In-Reply-To: <435467@nixpkgs.nixlore.dev>
References: <435467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435467#issuecomment-3211949821
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce this, by replacing s3proxy's `mvnHash` with a bogus hash, and re-running the build on a machine of mine without any proxy / custom CA configured.

maven did fetch everything without errors, and then Nix came back with a FOD mismatch, having produced the non-bogus hash as expected.

The logic added in https://github.com/NixOS/nixpkgs/pull/420608 should only apply if you configure a custom CA certificate chain.

You mention some docker setup? Can you check what `NIX_SSL_CERT_FILE` points to during your builds, and manually inspect whether it contains a root to the CA your artifactory maven repo you're trying to connect to?

Can you cross-check with a linux VM running NixOS to rule out anything funky in the docker image?

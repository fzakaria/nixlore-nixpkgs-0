From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-maven-package: unable to find valid certification path
Date: Fri, 22 Aug 2025 07:49:58 +0000
Message-ID: <435467.c3213424371@nixpkgs.nixlore.dev>
In-Reply-To: <435467@nixpkgs.nixlore.dev>
References: <435467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435467#issuecomment-3213424371
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_SSL_CERT_FILE` is usually an override. It shouldn't be set in the docker image except there is a need to override it.

The suggested change in conditional will only work in places where we don't properly sandbox (like in the Docker container). Builds with an enabled sandbox don't have `/etc/ssl/certs` visible in the build.

I think there's two bugs here:

 - the NixOS/nix container image setting `NIX_SSL_CERT_FILE` even though it shouldn't and not having proper sandboxing, causing you to see...
 - Java stumbling over our default set of CA certificates

I did a bit of looking around in nixpkgs, openjdk also has tooling to generate trust stores from our cacerts - see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/8/generate-cacerts.pl, which includes some workarounds - potentially the ones we run into with our script.

You could try replacing https://github.com/NixOS/nixpkgs/blob/7d760303bf46814c2515b8200f4feb9630822295/pkgs/by-name/ma/maven/build-maven-package.nix#L61-L67 with a call to this perl code and see if this fixes things for you?

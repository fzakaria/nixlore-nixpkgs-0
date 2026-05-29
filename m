From: "MaybeJustJames" <MaybeJustJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: balena-cli: has empty `@balena/compose-parser/bin/`, breaking `balena push`
Date: Fri, 29 May 2026 13:55:34 +0000
Message-ID: <525202.c4575990754@nixpkgs.nixlore.dev>
In-Reply-To: <525202@nixpkgs.nixlore.dev>
References: <525202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525202#issuecomment-4575990754
X-GitHub-Login: MaybeJustJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Node.js CLI depends on `@balena/compose-composer`. This dependency has a [postinstall script](https://github.com/balena-io-modules/balena-compose-parser/blob/main/package.json#L17) which I suppose is not run by nix. That builds or downloads the GO program that does the parsing. So the tool to do the parsing is not present for the `balena-cli` nix package to use.

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift: SwiftUI `@State` fails on Darwin since 6.4 (SwiftUIMacros plugin not found)
Date: Thu, 19 Nov 2026 13:20:05 +0000
Message-ID: <590363.c7010316195@nixpkgs.nixlore.dev>
In-Reply-To: <590363@nixpkgs.nixlore.dev>
References: <590363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590363#issuecomment-7010316195
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be sufficient to add `open-apple-macros` to your package’s `buildInputs`, but it’s not working. (The [documentation](https://nixos.org/manual/nixpkgs/unstable/#ssec-swift-macros) says `depsBuildBuild`, but that doesn’t work either.)

I’m looking into why it’s not working. We already have a few packages using these macros, but they’re not using SwiftPM. They use their own build systems, which are manually injecting the correct `-external-plugin-path` for the macros.

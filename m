From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow spaces in pathsToLink
Date: Tue, 14 Oct 2025 23:43:35 +0000
Message-ID: <451871.c3403991084@nixpkgs.nixlore.dev>
In-Reply-To: <451871@nixpkgs.nixlore.dev>
References: <451871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451871#issuecomment-3403991084
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I oppose adding a space-escaping feature to `pathsToLink`, which we will have to deprecate and remove after having a proper solution to preserve white space characters. That would be even more challenging than `python3Packages.buildPythonPackage`'s `pytestFlagsArray` deprecation, as there will be no renaming.

As a "simpler" workaround, we could consider passing `pathsToLinkJSON` or `pathsToLinkEscaped` to the builder as part of the implementation detail. This way we could preserve the `pathsToLink` interface while preserving the white spaces.

Another pitfall is backslash (`\`) being a legal character to construct  file names, which should also be escaped if we choose to escape white spaces with backslash.

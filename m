From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sun, 03 May 2026 09:28:24 +0000
Message-ID: <473267.c4365853005@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#issuecomment-4365853005
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entire point of this is to get the `clientLibOnly` attribute in so the i686 build can enable the flag and match the x64 build's attributes and overrides. These two builds are then merged into a single build with `symlinkJoin`, which places the host architecture and the i686 build in the right place to consume as a replacement for the regular host architecture monado package.

Doing it like this means that any overrides an end user provides for the package filters down to both packages without requiring the end user to do 2 sets of overrides.
Regardless of the end implementation for the merged build, `clientLibOnly` needs to exist so this mode of operation for monado's libraries in an openxr client is supported.

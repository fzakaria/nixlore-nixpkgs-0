From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibcLocales{,Utf8}: signal availability via `meta.platforms`, not `null`
Date: Sat, 31 Jan 2026 18:44:56 +0000
Message-ID: <481844.r3733242864@nixpkgs.nixlore.dev>
In-Reply-To: <481844@nixpkgs.nixlore.dev>
References: <481844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481844#pullrequestreview-3733242864
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `++ lib.optionals` pattern is quite verbose - maybe it'd be possible to introduce a helper? -- à la:

```nix
buildInputs = with pkgs; [
  # ...
  (lib.whenAvailableOn stdenv.hostPlatform glibcLocales)
];
```

This would make the diff shorter and thus easier to verify.

Other than that, LGTM (not approving, since I don't feel qualified enough to give a definitive yes/no, just dropping my thoughts).

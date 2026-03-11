From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Mar 2026 19:54:51 +0000
Message-ID: <487711.c4041809050@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4041809050
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting the setup hook in `buildInputs` is weird because `electronWrap` is run on the build platform. My idea is that we directly define `electronWrapHook` in the top level instead of as an attribute of `electron`. Then, it looks for the Electron in `HOST_PATH`. In the end the API will be like this:

```nix
stdenv.mkDerivation {
  # ...
  buildInputs = [ electron ];
  nativeBuildInputs = [ electronWrapHook ];
}
```

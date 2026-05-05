From: "TonyWu20" <TonyWu20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Tue, 05 May 2026 18:07:06 +0000
Message-ID: <514273.c4381795315@nixpkgs.nixlore.dev>
In-Reply-To: <514273@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#issuecomment-4381795315
X-GitHub-Login: TonyWu20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I've done on `aarch64-darwin`:
```nix
 { lib
, rustPlatform
, fetchFromGitHub
, fetchurl
, stdenv
}:
let
  v8_version = "137.3.0";
  arch = stdenv.hostPlatform.rust.rustcTarget;
  librusty_v8 = fetchurl {
    name = "librusty_v8-${v8_version}";
    url = "https://github.com/denoland/rusty_v8/releases/download/v${v8_version}/librusty_v8_release_${arch}.a.gz";
    sha256 = "sha256-YFA9ZyTlUsRrAewmChXnnobEcVtxl8XGJ0iRG/H04HA="; # Run nix-prefetch-url to get this
  };
in
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "obscura";
  version = "0.1.2";
  src = fetchFromGitHub {
    owner = "h4ckf0r0day";
    repo = "obscura";
    rev = "v${finalAttrs.version}";
    hash = "sha256-1+E7m2DlcXDOgJiKvpqiAqIoY2bFbnFuhrkOBg4oraM=";
  };
  cargoHash = "sha256-3yuXm5oKglHSs6iGYTfvNj8Hy5zBb58OCMZU8BfcUPY=";
  RUSTY_V8_ARCHIVE = librusty_v8;
  nativeBuildInputs = [ final.pkg-config ];
  buildInputs = [ final.openssl ];
  meta = {
    description = "The open-source headless browser for AI agents and web scraping.";
    longDescription = ''
      Obscura is a headless browser engine written in Rust, built for web scraping and AI agent automation.
      It runs real JavaScript via V8, supports the Chrome DevTools Protocol, and acts as a drop-in replacement for headless Chrome with Puppeteer and Playwright.
    ''
    ;
    homepage = "https://github.com/h4ckf0r0day/obscura";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ "TonyWu20" ];
    mainProgram = "obscura";
    platforms = with lib.platforms;[
      "x86_64-linux"
      "aarch64-darwin"
      "x86_64-darwin"
    ];
  };
})
```

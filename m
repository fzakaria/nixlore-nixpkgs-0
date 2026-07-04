From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge-rev: Incompatible with mihomo 1.19.27
Date: Sat, 04 Jul 2026 17:00:40 +0000
Message-ID: <535128.c4883148344@nixpkgs.nixlore.dev>
In-Reply-To: <535128@nixpkgs.nixlore.dev>
References: <535128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535128#issuecomment-4883148344
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ardenet Downgrading `mihomo` to 1.19.26 for `clash-verge-rev` works for me.
Here is the overlay example:
```
(
  final: prev: {

    mihomo_1_19_26 = prev.mihomo.overrideAttrs (old: rec {

      version = "1.19.26";

      src = final.fetchFromGitHub {
        owner = "MetaCubeX";
        repo = "mihomo";
        rev = "v${version}";
        hash = "sha256-As0MqIGHs1Gn+aUWpeFsC231n9v7lBNmGlQdAwVWcJs=";
      };

      vendorHash = "sha256-ySpBMR/djPPs1aTw7yiCrCFxDFsvRfTJEChg8v1C408=";
    });

    clash-verge-rev = prev.clash-verge-rev.override {

      mihomo = final.mihomo_1_19_26;
    };
  }
)
```

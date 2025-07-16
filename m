From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: jdk-dashboard
Date: Wed, 16 Jul 2025 19:10:26 +0000
Message-ID: <425878.c3079951341@nixpkgs.nixlore.dev>
In-Reply-To: <425878@nixpkgs.nixlore.dev>
References: <425878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425878#issuecomment-3079951341
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current output on `aarch64-darwin` is:

```
$ nix-instantiate --eval --strict --json ./maintainers/scripts/jdk-dashboard.nix | jq
{
  "corretto11": "11.0.26.4.1",
  "corretto17": "17.0.14.7.1",
  "corretto21": "21.0.6.7.1",
  "openjdk11": "11.0.24",
  "openjdk17": "17.0.12",
  "openjdk21": "21.0.4",
  "openjdk24": "24.0.1",
  "semeru-bin-11": "11.0.23",
  "semeru-bin-17": "17.0.9",
  "semeru-bin-21": "21.0.3",
  "semeru-jre-bin-11": "11.0.23",
  "semeru-jre-bin-17": "17.0.9",
  "semeru-jre-bin-21": "21.0.3",
  "temurin-bin-23": "23.0.2",
  "temurin-bin-24": "24.0.1",
  "temurin-jre-bin-11": "11.0.27",
  "temurin-jre-bin-17": "17.0.15",
  "temurin-jre-bin-21": "21.0.7",
  "temurin-jre-bin-23": "23.0.2",
  "temurin-jre-bin-24": "24.0.1",
  "zulu11": "11.0.24",
  "zulu17": "17.0.12",
  "zulu21": "21.0.4",
  "zulu24": "24.0.1"
}
```

`jetbrains.jdk`, `graalvmPackages.graalvm-ce`, and `graalvmPackages.graalvm-oracle` are not currently included because they are sub-packages and the script doesn't handle that yet.  @Infinidoge suggested I look at `lib.recurseIntoAttrs` (and I also discovered `lib.makeScope` which seems related) but I am new to Nixpkgs programming and have much to learn. So, I'm definitely looking for help with this project and would even be happy if someone else took the lead.

From: "nyakase" <nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trailer: init at 1.9.0
Date: Thu, 17 Sep 2026 12:50:51 +0000
Message-ID: <564003.rc4037005328@nixpkgs.nixlore.dev>
In-Reply-To: <564003.patch.d16e3954cb9a@nixpkgs.nixlore.dev>
References: <564003@nixpkgs.nixlore.dev> <564003.patch.d16e3954cb9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564003#discussion_r4037005328
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trailer/package.nix b/pkgs/by-name/tr/trailer/package.nix

```suggestion
      url=$(curl --fail --silent --show-error ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
```
The unauthenticated ratelimit is [60 req/hr/IP](https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api?apiVersion=2026-03-10#primary-rate-limit-for-unauthenticated-users). Right now the bot-automated updates don't work for Darwin packages but not a bad idea to authenticate for when it works.

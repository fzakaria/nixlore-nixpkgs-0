From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: traccar: evaluate use of minimal jdk
Date: Tue, 26 May 2026 07:40:23 +0000
Message-ID: <522507.c4541696927@nixpkgs.nixlore.dev>
In-Reply-To: <522507@nixpkgs.nixlore.dev>
References: <522507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522507#issuecomment-4541696927
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more digging, it seems like
```nix
jre = jre_minimal.override {
  jdk = jdk_headless;
  modules = [
    "java.desktop"
    "java.logging"
    "java.management"
    "java.naming"
    "java.sql"
  ];
};
```
is the most minimal JRE package that Traccar can use.

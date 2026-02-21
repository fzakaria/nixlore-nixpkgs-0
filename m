From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb*: move CXXFLAGS into env for structuredAttrs
Date: Sat, 21 Feb 2026 09:49:11 +0000
Message-ID: <490780.c3938529396@nixpkgs.nixlore.dev>
In-Reply-To: <490780@nixpkgs.nixlore.dev>
References: <490780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490780#issuecomment-3938529396
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is unfortunate - and surprising to me. The new errors are related to undefined functions:

```
/nix/var/nix/builds/nix-92941-472485120/mariadb-11.4.9/storage/mroonga/vendor/groonga/lib/com.c:946:24: error: call to undeclared function 'getaddrinfo'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
/nix/var/nix/builds/nix-92941-472485120/mariadb-11.4.9/storage/mroonga/vendor/groonga/lib/com.c:962:30: error: call to undeclared function 'gai_strerror'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
/nix/var/nix/builds/nix-92941-472485120/mariadb-11.4.9/storage/mroonga/vendor/groonga/lib/com.c:996:3: error: call to undeclared function 'freeaddrinfo'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
/nix/var/nix/builds/nix-92941-472485120/mariadb-11.4.9/storage/mroonga/vendor/groonga/lib/com.c:1069:24: error: call to undeclared function 'getaddrinfo'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
/nix/var/nix/builds/nix-92941-472485120/mariadb-11.4.9/storage/mroonga/vendor/groonga/lib/com.c:1088:38: error: call to undeclared function 'gai_strerror'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
```

and I don't see any changes in the log in the configure phase, so I don't know why this is a problem now. Since I can't test on Darwin, either someone else needs to weigh in or we should revert this?

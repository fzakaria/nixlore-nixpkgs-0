From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 13.0.3 -> 13.0.4, forgejo-lts: 11.0.8 -> 11.0.9
Date: Thu, 08 Jan 2026 15:26:24 +0000
Message-ID: <478103.c3724378502@nixpkgs.nixlore.dev>
In-Reply-To: <478103@nixpkgs.nixlore.dev>
References: <478103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478103#issuecomment-3724378502
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check phase is currently failing with
```
Running phase: checkPhase
?       forgejo.org     [no test files]
ok      forgejo.org/build/codeformat    0.003s
ok      forgejo.org/build/lint-locale   0.006s
ok      forgejo.org/build/lint-locale-usage     0.039s
2026/01/08 15:20:15 ...s/storage/storage.go:157:initAttachments() [I] Initialising Attachment storage with type: local
2026/01/08 15:20:15 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata2062028232/attachments
2026/01/08 15:20:15 ...s/storage/storage.go:147:initAvatars() [I] Initialising Avatar storage with type: local
2026/01/08 15:20:15 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata2062028232/avatars
2026/01/08 15:20:15 ...s/storage/storage.go:173:initRepoAvatars() [I] Initialising Repository Avatar storage with type: local
2026/01/08 15:20:15 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata2062028232/repo-avatars
2026/01/08 15:20:15 ...s/storage/storage.go:179:initRepoArchives() [I] Initialising Repository Archive storage with type: local
2026/01/08 15:20:15 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata2062028232/repo-archive
2026/01/08 15:20:15 ...s/storage/storage.go:189:initPackages() [I] Initialising Packages storage with type: local
2026/01/08 15:20:15 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata2062028232/packages
2026/01/08 15:20:15 ...s/storage/storage.go:200:initActions() [I] Initialising Actions storage with type: local
2026/01/08 15:20:15 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata2062028232/actions_log
2026/01/08 15:20:15 ...s/storage/storage.go:204:initActions() [I] Initialising ActionsArtifacts storage with type: local
2026/01/08 15:20:15 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/go-build4069822129/b001/data/actions_artifacts

[1] Test Check
OK

All done (checks: 1).

Forgejo: Protocol: format length error

Forgejo: Protocol: format length error

Forgejo: Protocol: write error

Forgejo: Protocol: write error
unable to write log message of "console-default" (write |1: broken pipe): [50 48 50 54 47 48 49 47 48 56 32 49 53 58 50 48 58 49 54 32 46 46 46 108 101 115 47 115 116 111 114 97 103 101 47 108 111 99 97 108 46 103 111 58 51 51 58 78 101 119 76 111 99 97 108 83 116 111 114 97 103 101 40 41 32 91 73 93 32 67 114 101 97 116 105 110 103 32 110 101 119 32 76 111 99 97 108 32 83 116 111 114 97 103 101 32 97 116 32 47 98 117 105 108 100 47 84 101 115 116 77 105 103 114 97 116 101 65 99 116 105 111 110 115 65 114 116 105 102 97 99 116 115 55 55 49 50 56 49 51 57 52 47 48 48 49 10]
unable to write log message of "console-default" (write |1: broken pipe): [50 48 50 54 47 48 49 47 48 56 32 49 53 58 50 48 58 49 54 32 46 46 46 108 101 115 47 115 116 111 114 97 103 101 47 108 111 99 97 108 46 103 111 58 51 51 58 78 101 119 76 111 99 97 108 83 116 111 114 97 103 101 40 41 32 91 73 93 32 67 114 101 97 116 105 110 103 32 110 101 119 32 76 111 99 97 108 32 83 116 111 114 97 103 101 32 97 116 32 47 98 117 105 108 100 47 84 101 115 116 77 105 
```

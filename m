From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need `restic` module `extraForget` options
Date: Fri, 05 Dec 2025 18:24:39 +0000
Message-ID: <468191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468191
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is somewhat related to [this issue](https://github.com/NixOS/nixpkgs/issues/465973#issuecomment-3617934928) in that the precondition is running multiple backups to the same repository.

In order for this to not fail too often due to the repository already being locked by backup 1 when backup 2 also starts operating, I tried setting `--retry-lock 48h` in `extraBackupArgs`. This does reduce failure rates by a lot, but the problem is that I need this option applied to the consecutive `unlock` and `forget` commands as well.

You'd think that you could just add `--retry-lock <time>` to `extraOptions`, but to my surprise, this doesn't seem to work &hyphen; even though `restic --help` lists this as a globally available option.

Unfortunately, I currently see no other way to configure the application of this option so that it would also be inserted after `[unlock|forget]`.

So, I propose adding `extraForgetOptions` or a more general `extraCommandOptions`.

@felipeqq2 @Tert0 @eyJhb @cheriimoya

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468191

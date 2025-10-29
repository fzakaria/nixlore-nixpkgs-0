From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/restic: group backups by repository
Date: Wed, 29 Oct 2025 13:36:18 +0000
Message-ID: <456723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456723
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently a separate service is created for every backup, each of which (optionally) includes prune and check operations. It is often necessary or desired to define multiple backup operations to the same repository, e.g. when using `command`.
Therefore I believe it would be beneficial to allow grouping multiple backups to the same repository together in some form, so that less work has to be duplicated and operations like prune or check can be elegantly done after all backups to that repository have finished.

Multiple approaches come to mind, we could modify the module config and make grouping explicit, or we could infer the groups automatically from the repository. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456723

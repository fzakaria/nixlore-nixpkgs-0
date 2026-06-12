From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix darwin permissions for statically linked plugins
Date: Fri, 12 Jun 2026 13:13:21 +0000
Message-ID: <530890.c4691583228@nixpkgs.nixlore.dev>
In-Reply-To: <530890@nixpkgs.nixlore.dev>
References: <530890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530890#issuecomment-4691583228
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwebengine currently has a failure on darwin: https://github.com/NixOS/nixpkgs/issues/514179

When cherry picked onto `09061f748ee21f68a089cd5d91ec1859cd93d0be` (the most recent successful hydra build of qt6.qtwebengine for aarch64-darwin), I can confirm that this patch results in a build of golden cheetah with working bluetooth, with no other changes to that package (making https://github.com/NixOS/nixpkgs/pull/530885 unnecessary), and the PoC test package above also builds successfully (including its `checkPhase`).

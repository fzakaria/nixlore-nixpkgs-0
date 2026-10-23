From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: 26.1013.40934 -> 26.1016.61520
Date: Fri, 23 Oct 2026 04:38:31 +0000
Message-ID: <577591.r5623952603@nixpkgs.nixlore.dev>
In-Reply-To: <577591@nixpkgs.nixlore.dev>
References: <577591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577591#pullrequestreview-5623952603
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ChatGPT downloads additional runtime binaries (nodejs and python), which fail to execute on NixOS. We should consider using `buildFHSEnv` (but this may not work with codex bubblewrap...).
```text
[ArtifactSessionHostLifecycle] ... Could not start dynamically linked executable: /home/<user>/.config/Codex/artifact-sessions/runtime-generations/generation-<id>/runtime/bin/node
[primary-runtime-installer] ... executable=node exitCode=127 outcome=failed ... NixOS cannot run dynamically linked executables intended for generic linux environments out of the box.
[primary-runtime-installer] ... executable=python exitCode=127 outcome=failed ... NixOS cannot run dynamically linked executables intended for generic linux environments out of the box.
```

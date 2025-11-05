From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Wed, 05 Nov 2025 17:29:17 +0000
Message-ID: <458544.c3492482814@nixpkgs.nixlore.dev>
In-Reply-To: <458544@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#issuecomment-3492482814
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something goes wrong in this file, probably in this function: https://github.com/facebook/pyrefly/blob/92478cc5/pyrefly/lib/test/lsp/lsp_interaction/configuration.rs#L56

The two tests `test_pythonpath_change` and `test_workspace_pythonpath_ignored_when_set_in_config_file` seem to not find the files that are supposed to be created by the `setup_dummy_interpreter` calls within them.

Need help from someone more well-versed in Nix and Rust.

---

**[EDIT]**: The failing tests try to write to (and then read from) `/tmp`, which we can't do in builders, I think. Trying to figure out ways around that. If anyone has ideas, suggestions are very welcome and appreciated.

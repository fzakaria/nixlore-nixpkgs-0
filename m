From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.19.1 -> 0.20.0
Date: Thu, 19 Nov 2026 18:39:18 +0000
Message-ID: <590506.rc4633369299@nixpkgs.nixlore.dev>
In-Reply-To: <590506.patch.43ef2c5ad0fb@nixpkgs.nixlore.dev>
References: <590506@nixpkgs.nixlore.dev> <590506.patch.43ef2c5ad0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590506#discussion_r4633369299
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch b/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch
> @@ -16,6 +16,7 @@ index 2c7cbe1fb..f25f13754 100644
>   }
>   
>   func TestRestoreWithPermissionFailure(t *testing.T) {
> + 	repository.TestInjectKey(t, restic.TestParseID("18493b1f93ad90b6bce7ed3afa93395a1f90e981f04145c03e5958cafa2ee33b"), `{"mac":{"k":"7ftgSq7jNM2HiGCyY9TYrg==","r":"o+1bB0wApwqoG7oAXOLyDw=="},"encrypt":"i57gVfyYp9HmXjzE0dSZyrkp2FN9LE75uWFjOuWze1M="}`)
>  +	t.Skip("Skipping testing restore with permission failure")

Instead of this maybe you can consider adding this to `checkFlags` of `buildGoModule`.

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Allow jukebox mode to work
Date: Thu, 29 Oct 2026 00:48:05 +0000
Message-ID: <579919.c6484729114@nixpkgs.nixlore.dev>
In-Reply-To: <579919@nixpkgs.nixlore.dev>
References: <579919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579919#issuecomment-6484729114
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
vm-test-run-navidrome> ERRO[0000] SQL: `SELECT user.*, COALESCE(json_group_array(json_object(
vm-test-run-navidrome>                          'id', library.id,
vm-test-run-navidrome>                          'name', library.name,
vm-test-run-navidrome>                          'path', library.path,
vm-test-run-navidrome>                          'remote_path', library.remote_path,
vm-test-run-navidrome>                          'last_scan_at', library.last_scan_at,
vm-test-run-navidrome>                          'last_scan_started_at', library.last_scan_started_at,
vm-test-run-navidrome>                          'full_scan_in_progress', library.full_scan_in_progress,
vm-test-run-navidrome>                          'updated_at', library.updated_at,
vm-test-run-navidrome>                          'created_at', library.created_at
vm-test-run-navidrome>                  )) FILTER (WHERE library.id IS NOT NULL), '[]') AS libraries_json FROM user LEFT JOIN user_library ul ON user.id = ul.user_id LEFT JOIN library ON ul.library_id = library.id WHERE user.is_admin = {:p0} GROUP BY user.id ORDER BY updated_at 1
vm-test-run-navidrome> ERRO[0000] SQL: `SELECT count(distinct user.id) as count FROM user ORDER BY user.id`  args="map[]" elapsedTime=3.6ms error="no such table: user" rowsAffected=1 sqliteCode=1 sqliteExtended=1
vm-test-run-navidrome> ERRO[0000] No admin user found!                          error="no such table: user"
vm-test-run-navidrome> ERRO[0000] SQL: `SELECT user.*, COALESCE(json_group_array(json_object(
vm-test-run-navidrome>                          'id', library.id,
vm-test-run-navidrome>                          'name', library.name,
vm-test-run-navidrome>                          'path', library.path,
vm-test-run-navidrome>                          'remote_path', library.remote_path,
vm-test-run-navidrome>                          'last_scan_at', library.last_scan_at,
vm-test-run-navidrome>                          'last_scan_started_at', library.last_scan_started_at,
vm-test-run-navidrome>                          'full_scan_in_progress', library.full_scan_in_progress,
vm-test-run-navidrome>                          'updated_at', library.updated_at,
vm-test-run-navidrome>                          'created_at', library.created_at
vm-test-run-navidrome>                  )) FILTER (WHERE library.id IS NOT NULL), '[]') AS libraries_json FROM user LEFT JOIN user_library ul ON user.id = ul.user_id LEFT JOIN library ON ul.library_id = library.id WHERE user.user_name = {:p0} COLLATE NOCASE GROUP BY user.id`  ar1
vm-test-run-navidrome> FATA[0000] failed to check existing username: no such table: user
```
It seems creating the initial user via the CLI just crashes it. Will report upstream.

From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Fri, 21 Nov 2025 10:15:52 +0000
Message-ID: <463349.c3562341283@nixpkgs.nixlore.dev>
In-Reply-To: <463349@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#issuecomment-3562341283
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@algomaster99 You can use this as a workaround for now:
https://github.com/immich-app/immich/issues/24009#issuecomment-3555513228

i.e., run
```sql
UPDATE system_metadata SET value = value::jsonb || '{\"newVersionCheck\": {\"enabled\": false}}'::jsonb WHERE key = 'system-config';

DELETE FROM system_metadata WHERE key = 'version-check-state';
```

on the database (`sudo -u postgres psql immich` to get a shell)

EDIT: If you are setting your config declaratively, you should set `services.immich.settings.newVersionCheck.enabled = false;` instead of running the first command (`UPDATE` query)

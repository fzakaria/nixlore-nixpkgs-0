From: "shrimptech26" <shrimptech26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrpp: core dump during start
Date: Sat, 13 Dec 2025 09:56:07 +0000
Message-ID: <467610.c3649170169@nixpkgs.nixlore.dev>
In-Reply-To: <467610@nixpkgs.nixlore.dev>
References: <467610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467610#issuecomment-3649170169
X-GitHub-Login: shrimptech26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I also got this problem and debugged it a little. I believe the reason is race condition with `autoSaveWorker` function.

With nix patch `save` function does modify global `conf`, by injecting `@prefix@` back into it.
```c
void ConfigManager::save(bool lock) {
    if (lock) { mtx.lock(); }
    std::ofstream file(path.c_str());
    transformPaths(conf, false); 
    file << conf.dump(4);
    file.close();
    if (lock) { mtx.unlock(); }
}
```
so if `save` is called by `autoSaveWorker` before actual load of modules start, `conf` will have `@prefix@` in `modulesDirectory` and `resourcesDirectory`.

A crude solution, without fixing root cause would be to make timeout bigger, like x10 times.

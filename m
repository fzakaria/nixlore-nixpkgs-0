From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standardize `enable` option for attrset of submodules in service configurations
Date: Tue, 23 Sep 2025 15:13:32 +0000
Message-ID: <445560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445560
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### **Description**
Many NixOS services use `attrset of submodules` pattern for defining multiple instances/jobs/configurations, but lack a global `enable` option and individual submodule `enable` options. This makes it difficult for other modules to conditionally extend these configurations.

### **Problem**
Currently, services like `services.restic.backups` are structured as:
```nix
services.restic.backups = {
  job1 = { repository = "..."; };
  job2 = { repository = "..."; };
};
```
Other modules need to use guards like `lib.mkIf (config.services.restic.backups != {})` to conditionally extend configurations, but this approach has some flaws:

1. **Unintended service activation**: When multiple modules add paths/configurations, the service becomes active even if the user never intended to enable it, since the internal logic typically checks "if not empty, then enable"

2. **No granular control**: There's no way to disable individual jobs without removing the entire configuration from all modules (or by forcing `{}`) 

3. **Configuration conflicts**: Other modules cannot safely extend service configurations because any modification (like adding backup paths for that service within its own module) automatically activates the service due to the "non-empty" activation logic


### **Proposed Solution**
Simply adding an `enable` option (e.g. `services.restic.enable`) one level higher would be problematic: defaulting to `true` would defeat the purpose of having the option, while defaulting to `false` could silently disable existing configurations without users noticing. 
Additionally, this wouldn't always be possible because not all modules would have a "higher level" available.

My proposal is to nest the attrset one level deeper and add both global and individual `enable` options. This approach **prevents silent breakage** of existing configurations, which is especially important for critical services like backup systems (restic, borgbackup, etc.)

Before:
```
services.restic.backups = {
  local = { repository = "/backup"; };
  remote = { repository = "s3:bucket"; };
};
```
After:
```
services.restic.backups = {
  enable = true;  # Global enable for the entire backup system
  jobs = {        # Nested configurations (prevents silent breakage)
    local = { 
      enable = true;  # Individual job enable
      repository = "/backup"; 
    };
    remote = { 
      enable = false; # Individual job can be disabled
      repository = "s3:bucket"; 
    };
  };
};
```

Legacy behavior would be preserved during a transition period, allowing users to opt-in to the new structure. 
Old configurations would continue working unchanged, while new configurations would use the nested structure. This provides a full release cycle for users to migrate, with the nesting approach preventing silent configuration conflicts.


### **Services that could benefit**
- `services.restic.backups`
- `services.borgbackup.jobs`
- And many others using attrset of submodules without an enable option.


Would this standardization be welcomed? I'm happy to work on a PR if there's interest.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445560

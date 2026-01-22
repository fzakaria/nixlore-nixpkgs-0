From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: enable PGO on darwin
Date: Thu, 22 Jan 2026 00:35:57 +0000
Message-ID: <482484.c3781873525@nixpkgs.nixlore.dev>
In-Reply-To: <482484@nixpkgs.nixlore.dev>
References: <482484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482484#issuecomment-3781873525
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently crashes with:

```
firefox-unwrapped> Running "pip check" to verify compatibility between the system Python and the "mach" site.
firefox-unwrapped> Running "pip check" to verify compatibility between the system Python and the "common" site.
firefox-unwrapped> started SP3 server on port 8000
firefox-unwrapped> *** You are running in headless mode.
firefox-unwrapped> sandbox initialization failed: Operation not permitted
firefox-unwrapped> profile:
firefox-unwrapped>   (version 1)
firefox-unwrapped>
firefox-unwrapped>   (define should-log (param "SHOULD_LOG"))
firefox-unwrapped>   (define app-path (param "APP_PATH"))
firefox-unwrapped>   (define crashPort (param "CRASH_PORT"))
firefox-unwrapped>   (define home-path (param "HOME_PATH"))
firefox-unwrapped>   (define isRosettaTranslated (param "IS_ROSETTA_TRANSLATED"))
firefox-unwrapped>
firefox-unwrapped>   (define (moz-deny feature)
firefox-unwrapped>     (if (string=? should-log "TRUE")
firefox-unwrapped>       (deny feature)
firefox-unwrapped>       (deny feature (with no-log))))
firefox-unwrapped>
firefox-unwrapped>   (define (home-subpath home-relative-subpath)
firefox-unwrapped>     (subpath (string-append home-path home-relative-subpath)))
firefox-unwrapped>   (define (home-literal home-relative-literal)
firefox-unwrapped>     (literal (string-append home-path home-relative-literal)))
firefox-unwrapped>   (define (home-regex home-relative-regex)
firefox-unwrapped>     (regex (string-append "^" (regex-quote home-path) home-relative-regex)))
firefox-unwrapped>
firefox-unwrapped>   (moz-deny default)
firefox-unwrapped>   ; These are not included in (deny default)
firefox-unwrapped>   (moz-deny process-info*)
firefox-unwrapped>   (moz-deny nvram*)
firefox-unwrapped>   (moz-deny file-map-executable)
firefox-unwrapped>
firefox-unwrapped>   (if (string=? should-log "TRUE")
firefox-unwrapped>     (debug deny))
firefox-unwrapped>
firefox-unwrapped>   ; Needed for things like getpriority()/setpriority()/pthread_setname()
firefox-unwrapped>   (allow process-info-pidinfo process-info-setcontrol (target self))
firefox-unwrapped>
firefox-unwrapped>   (if (string=? isRosettaTranslated "TRUE")
firefox-unwrapped>     (allow file-map-executable (subpath "/private/var/db/oah")))
firefox-unwrapped>
firefox-unwrapped>   (allow file-map-executable file-read*
firefox-unwrapped>     (subpath "/System/Library")
firefox-unwrapped>     (subpath "/usr/lib")
firefox-unwrapped>     (subpath app-path))
firefox-unwrapped>
firefox-unwrapped>   (if (string? crashPort)
firefox-unwrapped>     (allow mach-lookup (global-name crashPort)))
firefox-unwrapped>
firefox-unwrapped>   (allow signal (target self))
firefox-unwrapped>   (allow sysctl-read)
firefox-unwrapped>   (allow file-read*
firefox-unwrapped>     (literal "/dev/random")
firefox-unwrapped>     (literal "/dev/urandom")
firefox-unwrapped>     (subpath "/usr/share/icu"))
firefox-unwrapped>
firefox-unwrapped>   ; For stat and symlink resolution
firefox-unwrapped>   (allow file-read-metadata (subpath "/"))
firefox-unwrapped>
firefox-unwrapped>   ; Timezone
firefox-unwrapped>   (allow file-read*
firefox-unwrapped>     (subpath "/private/var/db/timezone")
firefox-unwrapped>     (subpath "/usr/share/zoneinfo")
firefox-unwrapped>     (subpath "/usr/share/zoneinfo.default")
firefox-unwrapped>     (literal "/private/etc/localtime"))
firefox-unwrapped>
firefox-unwrapped>   ; Needed for some global preferences
firefox-unwrapped>   (allow file-read-data
firefox-unwrapped>     (literal "/Library/Preferences/.GlobalPreferences.plist")
firefox-unwrapped>     (home-literal "/Library/Preferences/.GlobalPreferences.plist")
firefox-unwrapped>     (home-regex #"/Library/Preferences/ByHost/\.GlobalPreferences.*")
firefox-unwrapped>     (home-literal "/Library/Preferences/com.apple.universalaccess.plist"))
firefox-unwrapped>
firefox-unwrapped>   (allow file-read-data (literal "/private/etc/passwd"))
firefox-unwrapped>
firefox-unwrapped>   (allow network-outbound
firefox-unwrapped>     (control-name "com.apple.netsrc")
firefox-unwrapped>     (literal "/private/var/run/mDNSResponder")
firefox-unwrapped>     (remote tcp)
firefox-unwrapped>     (remote udp))
firefox-unwrapped>
firefox-unwrapped>   (allow system-socket
firefox-unwrapped>     (require-all (socket-domain AF_SYSTEM)
firefox-unwrapped>       (socket-protocol 2)) ; SYSPROTO_CONTROL
firefox-unwrapped>       (socket-domain AF_ROUTE))
firefox-unwrapped>
firefox-unwrapped>   (allow network-bind network-inbound
firefox-unwrapped>     (local tcp)
firefox-unwrapped>     (local udp))
firefox-unwrapped>
firefox-unwrapped>   ; Distributed notifications memory.
firefox-unwrapped>   (allow ipc-posix-shm-read-data
firefox-unwrapped>     (ipc-posix-name "apple.shm.notification_center"))
firefox-unwrapped>
firefox-unwrapped>   ; Notification data from the security server database.
firefox-unwrapped>   (allow ipc-posix-shm
firefox-unwrapped>     (ipc-posix-name "com.apple.AppleDatabaseChanged"))
firefox-unwrapped>
firefox-unwrapped>   ; From system.sb
firefox-unwrapped>   (allow mach-lookup
firefox-unwrapped>     (global-name "com.apple.bsd.dirhelper")
firefox-unwrapped>     (global-name "com.apple.coreservices.launchservicesd")
firefox-unwrapped>     (global-name "com.apple.system.notification_center"))
firefox-unwrapped>
firefox-unwrapped>   ; resolv.conf and hosts file
firefox-unwrapped>   (allow file-read*
firefox-unwrapped>     (literal "/")
firefox-unwrapped>     (literal "/etc")
firefox-unwrapped>     (literal "/etc/hosts")
firefox-unwrapped>     (literal "/etc/resolv.conf")
firefox-unwrapped>     (literal "/private")
firefox-unwrapped>     (literal "/private/etc")
firefox-unwrapped>     (literal "/private/etc/hosts")
firefox-unwrapped>     (literal "/private/etc/resolv.conf")
firefox-unwrapped>     (literal "/private/var")
firefox-unwrapped>     (literal "/private/var/run")
firefox-unwrapped>     (literal "/private/var/run/resolv.conf")
firefox-unwrapped>     (literal "/var")
firefox-unwrapped>     (literal "/var/run"))
firefox-unwrapped>
firefox-unwrapped>   ; Certificate databases
firefox-unwrapped>   (allow file-read*
firefox-unwrapped>     (subpath "/private/var/db/mds")
firefox-unwrapped>     (subpath "/Library/Keychains")
firefox-unwrapped>     (subpath "/System/Library/Keychains")
firefox-unwrapped>     (subpath "/System/Library/Security")
firefox-unwrapped>     (home-subpath "/Library/Keychains"))
firefox-unwrapped>
firefox-unwrapped>   ; For enabling TCSM
firefox-unwrapped>   (allow sysctl-write
firefox-unwrapped>     (sysctl-name "kern.tcsm_enable"))
firefox-unwrapped>
firefox-unwrapped>   (define pgoDataDir (param "PGO_DATA_DIR"))
firefox-unwrapped>
firefox-unwrapped>   (allow file-write-data (subpath pgoDataDir))
firefox-unwrapped>   (allow file-write-create (subpath pgoDataDir))
firefox-unwrapped>
firefox-unwrapped> Sandbox error: sandbox_init() failed with error "Operation not permitted"
firefox-unwrapped> [GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt
```

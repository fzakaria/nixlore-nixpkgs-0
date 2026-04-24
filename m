From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freerdp: 3.24.2 -> 3.26.0
Date: Fri, 24 Apr 2026 00:15:59 +0000
Message-ID: <512944.c4309482920@nixpkgs.nixlore.dev>
In-Reply-To: <512944@nixpkgs.nixlore.dev>
References: <512944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512944#issuecomment-4309482920
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512944`
Commit: [`250a7af2e627397caf256167eb195e1618c3882b`](https://github.com/NixOS/nixpkgs/commit/250a7af2e627397caf256167eb195e1618c3882b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/250a7af2e627397caf256167eb195e1618c3882b..pull/512944/head))
Merge: [`2b1e3800a4a51d57f2d458afe3b2f1002e5fd9de`](https://github.com/NixOS/nixpkgs/commit/2b1e3800a4a51d57f2d458afe3b2f1002e5fd9de)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24864581350

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- gnome-connections
- gtk-frdp
- guacamole-server

  :white_check_mark: 25 packages built:

- brutespray
- crowbar
- crowbar.dist
- freerdp
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- medusa
- medusa.man
- phosh
- phosh-mobile-settings
- remmina
- weston
- winboat
- x11docker
- xwayland-run
- xwayland-run.man

---

Error logs: `x86_64-linux`

gtk-frdp
<pre>                 from /nix/store/vs0y7s0w8wqf3vs3ksx19mfc78h5kjf2-freerdp-3.25.0/lib/pkgconfig/../../include/winpr3/winpr/stream.h:26,
                 from /nix/store/vs0y7s0w8wqf3vs3ksx19mfc78h5kjf2-freerdp-3.25.0/lib/pkgconfig/../../include/freerdp3/freerdp/freerdp.h:25:
/nix/store/vs0y7s0w8wqf3vs3ksx19mfc78h5kjf2-freerdp-3.25.0/lib/pkgconfig/../../include/freerdp3/freerdp/codecs.h:102:47: note: declared here
  102 |                              FREERDP_API void codecs_free(rdpCodecs* codecs));
      |                                               ^~~~~~~~~~~
/nix/store/vs0y7s0w8wqf3vs3ksx19mfc78h5kjf2-freerdp-3.25.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:565:78: note: in definition of macro &#x27;WINPR_DEPRECATED_VAR&#x27;
  565 | #define WINPR_DEPRECATED_VAR(text, obj) [[deprecated(&quot;[deprecated] &quot; text)]] obj
      |                                                                              ^~~
../src/frdp-channel-clipboard.c: In function &#x27;fuse_session_thread_func&#x27;:
../src/frdp-channel-clipboard.c:632:32: warning: variable &#x27;result&#x27; set but not used [-Wunused-but-set-variable]
  632 |   gint                         result;
      |                                ^~~~~~
../src/frdp-channel-clipboard.c: In function &#x27;server_file_contents_request&#x27;:
../src/frdp-channel-clipboard.c:1674:7: warning: &#x27;stream&#x27; may be used uninitialized [-Wmaybe-uninitialized]
 1674 |       g_object_unref (stream);
      |       ^~~~~~~~~~~~~~~~~~~~~~~
../src/frdp-channel-clipboard.c:1598:35: note: &#x27;stream&#x27; was declared here
 1598 |   GFileInputStream               *stream;
      |                                   ^~~~~~
ninja: build stopped: subcommand failed.</pre>

guacamole-server
<pre>/nix/store/vs0y7s0w8wqf3vs3ksx19mfc78h5kjf2-freerdp-3.25.0/lib/pkgconfig/../../include/freerdp3/freerdp/codecs.h:102:47: note: declared here
  102 |                              FREERDP_API void codecs_free(rdpCodecs* codecs));
      |                                               ^~~~~~~~~~~
/nix/store/vs0y7s0w8wqf3vs3ksx19mfc78h5kjf2-freerdp-3.25.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:565:78: note: in definition of macro &#x27;WINPR_DEPRECATED_VAR&#x27;
  565 | #define WINPR_DEPRECATED_VAR(text, obj) [[deprecated(&quot;[deprecated] &quot; text)]] obj
      |                                                                              ^~~
rdp.c: In function &#x27;guac_rdp_handle_connection&#x27;:
rdp.c:552:15: error: &#x27;freerdp&#x27; {aka &#x27;struct rdp_freerdp&#x27;} has no member named &#x27;Authenticate&#x27;; did you mean &#x27;AuthenticateEx&#x27;?
  552 |     rdp_inst-&gt;Authenticate = rdp_freerdp_authenticate;
      |               ^~~~~~~~~~~~
      |               AuthenticateEx
make[4]: *** [Makefile:1360: libguac_client_rdp_la-rdp.lo] Error 1
make[4]: Leaving directory &#x27;/build/source/src/protocols/rdp&#x27;
make[3]: *** [Makefile:1473: all-recursive] Error 1
make[3]: Leaving directory &#x27;/build/source/src/protocols/rdp&#x27;
make[2]: *** [Makefile:767: all] Error 2
make[2]: Leaving directory &#x27;/build/source/src/protocols/rdp&#x27;
make[1]: *** [Makefile:551: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:471: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- gnome-connections
- gtk-frdp

  :white_check_mark: 24 packages built:

- brutespray
- crowbar
- crowbar.dist
- freerdp
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- medusa
- medusa.man
- phosh
- phosh-mobile-settings
- remmina
- weston
- x11docker
- xwayland-run
- xwayland-run.man

---

Error logs: `aarch64-linux`

gtk-frdp
<pre>                 from /nix/store/f6ssyjjzhnlv90pcyirkaiyb70x4764n-freerdp-3.25.0/lib/pkgconfig/../../include/winpr3/winpr/stream.h:26,
                 from /nix/store/f6ssyjjzhnlv90pcyirkaiyb70x4764n-freerdp-3.25.0/lib/pkgconfig/../../include/freerdp3/freerdp/freerdp.h:25:
/nix/store/f6ssyjjzhnlv90pcyirkaiyb70x4764n-freerdp-3.25.0/lib/pkgconfig/../../include/freerdp3/freerdp/codecs.h:102:47: note: declared here
  102 |                              FREERDP_API void codecs_free(rdpCodecs* codecs));
      |                                               ^~~~~~~~~~~
/nix/store/f6ssyjjzhnlv90pcyirkaiyb70x4764n-freerdp-3.25.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:565:78: note: in definition of macro &#x27;WINPR_DEPRECATED_VAR&#x27;
  565 | #define WINPR_DEPRECATED_VAR(text, obj) [[deprecated(&quot;[deprecated] &quot; text)]] obj
      |                                                                              ^~~
../src/frdp-channel-clipboard.c: In function &#x27;fuse_session_thread_func&#x27;:
../src/frdp-channel-clipboard.c:632:32: warning: variable &#x27;result&#x27; set but not used [-Wunused-but-set-variable]
  632 |   gint                         result;
      |                                ^~~~~~
../src/frdp-channel-clipboard.c: In function &#x27;server_file_contents_request&#x27;:
../src/frdp-channel-clipboard.c:1674:7: warning: &#x27;stream&#x27; may be used uninitialized [-Wmaybe-uninitialized]
 1674 |       g_object_unref (stream);
      |       ^~~~~~~~~~~~~~~~~~~~~~~
../src/frdp-channel-clipboard.c:1598:35: note: &#x27;stream&#x27; was declared here
 1598 |   GFileInputStream               *stream;
      |                                   ^~~~~~
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- brutespray
- gtk-frdp

  :white_check_mark: 4 packages built:

- freerdp
- medusa
- medusa.man
- remmina

---

Error logs: `aarch64-darwin`

brutespray
<pre>testing.tRunner.func1.2({0x103f25ea0, 0x49b2af99e050})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x103f25ea0?, 0x49b2af99e050?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x10407e320, 0x1040776c8})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/x90skysn3k/brutespray/v2/brute.TestBruteHTTPDigestAuth(0x49b2af9a8008)
	/nix/build/nix-5939-3697536414/source/brute/http_auth_test.go:24 +0x3c
testing.tRunner(0x49b2af9a8008, 0x104077250)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/x90skysn3k/brutespray/v2/brute	0.175s
FAIL</pre>

gtk-frdp
<pre>      |                                                  ^
../src/frdp-session.c:1070:15: warning: &#x27;GfxAVC444&#x27; is deprecated [-Wdeprecated-declarations]
 1070 |     settings-&gt;GfxAVC444 = FALSE;
      |               ^
/nix/store/bs7dmcgk18lfrxj3qnihhas1mp24icca-freerdp-3.25.0/lib/pkgconfig/../../include/freerdp3/freerdp/settings_types_private.h:738:2: note: &#x27;GfxAVC444&#x27; has been explicitly marked deprecated here
  738 |         SETTINGS_DEPRECATED(ALIGN64 BOOL GfxAVC444);        /* 3845 */
      |         ^
/nix/store/bs7dmcgk18lfrxj3qnihhas1mp24icca-freerdp-3.25.0/lib/pkgconfig/../../include/freerdp3/freerdp/settings_types_private.h:45:32: note: expanded from macro &#x27;SETTINGS_DEPRECATED&#x27;
   45 | #define SETTINGS_DEPRECATED(x) WINPR_DEPRECATED(x)
      |                                ^
/nix/store/bs7dmcgk18lfrxj3qnihhas1mp24icca-freerdp-3.25.0/lib/pkgconfig/../../include/winpr3/winpr/platform.h:567:50: note: expanded from macro &#x27;WINPR_DEPRECATED&#x27;
  567 | #define WINPR_DEPRECATED(obj) obj __attribute__((deprecated))
      |                                                  ^
../src/frdp-session.c:1152:16: warning: unused variable &#x27;settings&#x27; [-Wunused-variable]
 1152 |   rdpSettings *settings = self-&gt;priv-&gt;freerdp_session-&gt;context-&gt;settings;
      |                ^~~~~~~~
66 warnings and 7 errors generated.
[3/9] Compiling C object src/libgtk-frdp-0.2.dylib.p/frdp-display.c.o
[4/9] Compiling C object src/libgtk-frdp-0.2.dylib.p/frdp-channel-display-control.c.o
ninja: build stopped: subcommand failed.</pre>

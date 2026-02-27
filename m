From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 10.3.0 -> 11.1.0
Date: Fri, 27 Feb 2026 18:54:46 +0000
Message-ID: <492771.c3974536834@nixpkgs.nixlore.dev>
In-Reply-To: <492771@nixpkgs.nixlore.dev>
References: <492771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492771#issuecomment-3974536834
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long to look at this in-depth @doronbehar, I was out last week. 

I spent some time digging into this, because we are still following both Octave's old rules and their new system by passing something that both *is* a local file and does *not* look like a URL. After reading and debugging the Octave `pkg` script, the reason this occurs is despite us giving local paths in the shell script, the file path we pass in is not glob-expanded by the shell running the `postBuild` script from `build-env.nix`. This is the relevant set of lines from Octave about package installation. https://github.com/gnu-octave/octave/blob/d14378f7f79db2bafd861e35f50ac5db7053edbd/scripts/pkg/pkg.m#L581-L598

And the relevant output from Octave's debugger is shown below:
```
stopped in pkg at line 587 [/nix/store/jffbk7qr87pv1c2y06myksh0xy8xbndw-octave-11.1.0/share/octave/11.1.0/m/pkg/pkg.m]
587:         for file = files
debug> dbstep
stopped in pkg at line 588 [/nix/store/jffbk7qr87pv1c2y06myksh0xy8xbndw-octave-11.1.0/share/octave/11.1.0/m/pkg/pkg.m]
588:           file = char (file);
debug>
stopped in pkg at line 589 [/nix/store/jffbk7qr87pv1c2y06myksh0xy8xbndw-octave-11.1.0/share/octave/11.1.0/m/pkg/pkg.m]
589:           if (! isfile (file) && isempty (regexp (file, '^\w+://')))
debug> file
file = /nix/store/h6yi5lzbklbh8qg5clh1ii102yi5dhi1-octave-11.1.0-control-3.6.1/*.tar.gz
debug> isfile(file)
ans = 0
debug> dbstep
stopped in pkg at line 590 [/nix/store/jffbk7qr87pv1c2y06myksh0xy8xbndw-octave-11.1.0/share/octave/11.1.0/m/pkg/pkg.m]
590:             needs_pkg_lookup = true;
debug> dbstep
stopped in pkg at line 591 [/nix/store/jffbk7qr87pv1c2y06myksh0xy8xbndw-octave-11.1.0/share/octave/11.1.0/m/pkg/pkg.m]
591:             break;
debug>
stopped in pkg at line 596 [/nix/store/jffbk7qr87pv1c2y06myksh0xy8xbndw-octave-11.1.0/share/octave/11.1.0/m/pkg/pkg.m]
596:       if (needs_pkg_lookup)
debug> needs_pkg_lookup
needs_pkg_lookup = 1
```

In particular, the `file` variable is holding `/nix/store/h6yi5lzbklbh8qg5clh1ii102yi5dhi1-octave-11.1.0-control-3.6.1/*.tar.gz`, not `/nix/store/h6yi5lzbklbh8qg5clh1ii102yi5dhi1-octave-11.1.0-control-3.6.1/control-3.6.1-x86_64-pc-linux-gnu-api-v61.tar.gz`.

We could fix this in 2 ways:
  1. Make sure the `*.tar.gz` in the `install` command in https://github.com/NixOS/nixpkgs/blob/7c10ce1098ed2955f12eba6ad671ed0fd5899ff2/pkgs/development/interpreters/octave/build-env.nix#L72-L75 is expanded out. (I don't know why shell globbing is not kicking in there, but *is* in the Bash `if`).
  2. Use Octave's internal `get_description` and `getarch` functions to piece together the fully-qualified names of the Octave packages' outputs ourselves, the same way `pkg build` does inside Octave. https://github.com/gnu-octave/octave/blob/d14378f7f79db2bafd861e35f50ac5db7053edbd/scripts/pkg/private/build.m#L69-L97. I am not a fan of this one because now we need to track upstream Octave's package naming convention.

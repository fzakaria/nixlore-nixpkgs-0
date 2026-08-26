From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Wed, 26 Aug 2026 03:13:49 +0000
Message-ID: <556081.rc3859345560@nixpkgs.nixlore.dev>
In-Reply-To: <556081.patch.3514a2b8a9ce@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.patch.3514a2b8a9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3859345560
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64ap/package.nix b/pkgs/by-name/sm/sm64ap/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    # We must ignore building APCpp and linking with the version we built and rather use that of nixpkgs
> +    sed '/$(EXE): $(O_FILES) $(MIO0_FILES:.mio0=.o) $(SOUND_OBJ_FILES) $(ULTRA_O_FILES) $(GODDARD_O_FILES) $(if $(RPC_LIBS),$(BUILD_DIR).$(RPC_LIBS),) $(APCPP_LIB)/c\$(EXE): $(O_FILES) $(MIO0_FILES:.mio0=.o) $(SOUND_OBJ_FILES) $(ULTRA_O_FILES) $(GODDARD_O_FILES)' -i Makefile
> +    ST='$(LD) $(LDFLAGS_STATIC) -L $(BUILD_DIR) -o $@ $(O_FILES) $(SOUND_OBJ_FILES) $(ULTRA_O_FILES) $(GODDARD_O_FILES) $(LDFLAGS)'
> +    sed "/$ST \$(APCPP_LIB) -Wl,-rpath,./c\\\t$ST ${
> +      if with-discord-rpc then "-L${discord-rpc}/lib -ldiscord-rpc" else ""
> +    } -L${apcpp}/lib -lAPCpp $(pkg-config --libs sdl2 ixwebsocket zlib) -Wl,-rpath,." -i Makefile
> +    sed '/cp $(APCPP_LIB) $(BUILD_DIR)/d' -i Makefile
> +  '';

This might look cleaner if done and applied as a patch

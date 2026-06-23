From: "lordkiwiz" <lordkiwiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: libGLX_mesa returns NULL FBConfigs after llvm-21.1.8 toolchain drift on nixpkgs-unstable
Date: Tue, 23 Jun 2026 18:12:06 +0000
Message-ID: <518574.c4782129862@nixpkgs.nixlore.dev>
In-Reply-To: <518574@nixpkgs.nixlore.dev>
References: <518574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518574#issuecomment-4782129862
X-GitHub-Login: lordkiwiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** I finally found the root cause of this on my machine. It turned out to be a configuration clash rather than a bug in Mesa itself:                                                                                                                                                                                                                                          
                                                                                                                                                                                                                                                                                                                                                                                        
### The Cause: Outdated User Profile Shadowing Xwayland                                                                                                                                                                                                                                                                                                                                
Even though I had long deleted the standalone Home Manager configuration from my config files, the old generation was still active in my user profile. Because my environment `PATH` prioritized `~/.nix-profile/bin` over `/run/current-system/sw/bin`, my compositor was running an outdated `Xwayland` binary from that lingering generation.                                       
                                                                                                                                                                                                                                                                                                                                                                                        
1. This old `Xwayland` was compiled against `mesa-libgbm-25.1.0`.                                                                                                                                                                                                                                                                                                                      
2. When I updated my NixOS system to the latest unstable (Mesa `26.1.2`), `/run/opengl-driver` updated to the new Mesa release.                                                                                                                                                                                                                                                        
3. When `Xwayland` started, it attempted to load the new `dri_gbm.so` from `/run/opengl-driver` but failed due to the ABI/version mismatch with `libgbm-25.1.0`.                                                                                                                                                                                                                       
4. As a result, Glamor GBM failed to initialize, Xwayland fell back to software rendering (`llvmpipe`), and all GLX/X11 apps (like Steam and `glxinfo`) lost hardware acceleration.                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                                                                                                                                        
### Why it masked as a Mesa toolchain issue during my bisection                                                                                                                                                                                                                                                                                                                        
When I pinned the system-wide Mesa back to an older commit, the version mismatch between the system-wide drivers and my user-profile `Xwayland` disappeared, which made it look like the newer Mesa build was broken.                                                                                                                                                                  
                                                                                                                                                                                                                                                                                                                                                                                        
### Diagnostic check                                                                                                                                                                                                                                                                                                                                                                   
If anyone else runs into this, you can verify which binary is active by running:                                                                                                                                                                                                                                                                                                       
                                                                                                                                                                                                                                                                                                                                                                                        
```bash
# Check if Xwayland is running from your user profile (~/.nix-profile/bin)
which Xwayland

# Check what version of mesa-libgbm the active binary is linked to
ldd $(which Xwayland) | grep gb
```
If it is running from your user profile and linked to an older Mesa version than the system's  /run/opengl-driver/lib , removing the outdated package from the user profile resolves it:

```bash
nix-env -e home-manager-path 
```
After logging out and back in, the compositor successfully spawns the system-wide Xwayland, and hardware acceleration is restored.
──────
NixOS is truly wonderful in how it enables reproducibility and system isolation, but it also provides some of the most advanced, baffling, and fascinating ways to shoot yourself in the foot when state and old profiles silently overlap.

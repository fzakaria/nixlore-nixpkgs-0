From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] htb-toolkit: 0-unstable-2025-12-19 -> 1.0.0
Date: Wed, 07 Oct 2026 21:25:12 +0000
Message-ID: <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
In-Reply-To: <571504@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504/commits/a9ab6ed67204dd87e4499842ea18f7c6fbc9fc18
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-shell-prompt-change.patch         | 315 ------------------
 pkgs/by-name/ht/htb-toolkit/package.nix       |  23 +-
 pkgs/top-level/aliases.nix                    |   1 -
 3 files changed, 10 insertions(+), 329 deletions(-)
 delete mode 100644 pkgs/by-name/ht/htb-toolkit/disable-shell-prompt-change.patch

diff --git a/pkgs/by-name/ht/htb-toolkit/disable-shell-prompt-change.patch b/pkgs/by-name/ht/htb-toolkit/disable-shell-prompt-change.patch
deleted file mode 100644
index d841a3b2eb79..000000000000
--- a/pkgs/by-name/ht/htb-toolkit/disable-shell-prompt-change.patch
+++ /dev/null
@@ -1,315 +0,0 @@
---- a/src/main.rs	2025-08-25 13:02:46.484172665 +0200
-+++ b/src/main.rs	2025-08-25 13:04:40.721403934 +0200
-@@ -15,7 +15,6 @@
- use crate::utils::*;
- use crate::vpn::*;
- use std::fs;
--use std::path::Path;
- use std::process::Command;
- 
- #[tokio::main]
-@@ -47,16 +46,6 @@
-             eprintln!("Error creating folder: {err}");
-         }
-     }
--    
--    // Create HTB config file if not existing
--    let htb_config = format!("{home}/.htb.conf");
--
--    let file = Path::new(&htb_config);
--    if !file.exists() {
--        let lines = ["# HTB configuration file.\n\n", "# Enable/Disable shell prompt change\n", "prompt_change=true\n"];
--        fs::write(&htb_config, lines.join(""))
--            .expect("Failed to create HTB config file");
--    }
- 
-     // Initialize Xorg in WSL for secret-tool popup window
-     if is_wsl() && is_display_zero() {
-@@ -107,13 +96,6 @@
-                 let _ = play_machine(&args[2]).await;
-             }
-         }
--        "-p" => {
--            if args.len() < 3 || (args[2] != "true" && args[2] != "false") {
--                println!("Usage: {} -p <true|false>", args[0]);
--            } else {
--                prompt_setting(&args[2]);
--            }
--        }
-         "-r" => {
-             reset_machine().await;
-         }
---- a/src/manage.rs	2025-08-25 13:03:00.835291752 +0200
-+++ b/src/manage.rs	2025-08-25 13:18:21.770141852 +0200
-@@ -12,7 +12,6 @@
- use std::fs;
- use std::io::{self,Write};
- use std::path::PathBuf;
--use regex::Regex;
- use tokio::spawn;
- 
- pub async fn get_active_machine_info() {
-@@ -78,19 +77,14 @@
-     if machine_info.ip.is_empty() { //Starting Point case because SP IP address is assigned only after spawn of the machine
-         machine_info.ip = active_machine.ip;
-     }
--    let mut user_info = PlayingUser::get_playinguser(&appkey).await;
- 
-     // SP Machines change IP address when reset, so need to ask to write /etc/hosts
-     if machine_info.sp_flag {
-         let _ = add_hosts(&machine_info);
-     }
--
--    change_shell(&mut machine_info, &mut user_info);
- }
- 
- pub async fn stop_machine() {
--    let htb_path = format!("{}/.htb.conf", env::var("HOME").unwrap());
--    let htbconfig = HTBConfig::get_current_config(&htb_path);
-     let appkey = get_appkey();
-     let active_machine = ActiveMachine::get_active(&appkey).await;
- 
-@@ -130,31 +124,9 @@
- 
-         // Await the result of the blocking task
-         blocking_task.await.expect("Blocking task failed");
--
--        if htbconfig.promptchange { //If the prompt is set to change during the playing, when you stop the machine, it should restore the original shell
--            restore_shell();
--        }
-     }
- }
- 
--pub fn prompt_setting(option: &str) {
--    let home = env::var("HOME").unwrap_or_default();
--    let htb_config = format!("{home}/.htb.conf");
--
--    let content = fs::read_to_string(&htb_config)
--        .expect("Failed to read HTB config file");
--
--    let re = Regex::new(r"prompt_change=\w+")
--        .expect("Failed to create regular expression");
--
--    let new_content = re.replace(&content, format!("prompt_change={option}"));
--
--    fs::write(&htb_config, new_content.to_string())
--        .expect("Failed to write updated content to HTB config file");
--
--    println!("Prompt setting updated to: {option}");
--}
--
- fn find_menu_children_mut<'a>(value: &'a mut Value, name: &str) -> Option<&'a mut Vec<Value>> {
-     let obj = value.as_object_mut()?;
- 
---- a/src/play.rs	2025-08-25 13:03:09.912367073 +0200
-+++ b/src/play.rs	2025-08-25 13:06:49.170236608 +0200
-@@ -4,7 +4,6 @@
- use crate::types::*;
- use crate::utils::*;
- use crate::vpn::*;
--use std::env;
- use std::io::{self,Write};
- use reqwest::Client;
- use serde::Serialize;
-@@ -29,8 +28,6 @@
- pub async fn play_machine(machine_name: &str) -> Result<(), Box<dyn std::error::Error>> {
-     let appkey = get_appkey();
-     let appkey_clone = appkey.clone(); // Clone the necessary data to avoid borrowed value error
--    let htb_path = format!("{}/.htb.conf", env::var("HOME").unwrap());
--    let htbconfig = HTBConfig::get_current_config(&htb_path);
-     
-     let mut machine_info = PlayingMachine::get_machine(machine_name, &appkey).await;
- 
-@@ -107,7 +104,7 @@
-     
-     machine_info.ip = get_ip(&appkey_clone).await; // For Starting Point machines and VIP and VIP+ VPNs, if I call the play API two times on the same machine, the old IP address associated to the machine can still live for some seconds providing a wrong IP related to the new same machine. For this reason, it is better to compute always the IP address (no problems for free VPNs because they associate always the same IP address to the same machine)
- 
--    let mut user_info = PlayingUser::get_playinguser(&appkey_clone).await; // Before this it is needed to run HTB VPN to take the Attacker IP address
-+    let user_info = PlayingUser::get_playinguser(&appkey_clone).await; // Before this it is needed to run HTB VPN to take the Attacker IP address
- 
-     let _ = print_banner();
- 
-@@ -119,10 +116,6 @@
-         println!("{BGREEN}Hey! You have already found the Root Flag! Keep it up!{RESET}");
-     }
- 
--    if htbconfig.promptchange { //If the prompt is set to change during the playing...
--        change_shell(&mut machine_info, &mut user_info);
--    }
--
-     // Writing /etc/hosts
-     let _ = add_hosts(&machine_info);
- 
---- a/src/types.rs	2025-08-25 13:03:30.716513609 +0200
-+++ b/src/types.rs	2025-08-25 13:07:49.414296572 +0200
-@@ -2,7 +2,6 @@
- use crate::colors::*;
- use crate::utils::get_interface_ip;
- use core::time::Duration;
--use std::fs;
- use std::process;
- use std::thread::sleep;
- 
-@@ -475,37 +474,4 @@
-             ip: userip,
-         }
-     }
--}
--
--pub struct HTBConfig {
--    pub promptchange: bool,
--}
--
--impl HTBConfig {
--
--    pub fn get_current_config(htb_config: &str) -> Self {
--        HTBConfig {
--            promptchange: Self::get_prompt_change(htb_config),
--        }
--    }
--
--    fn get_prompt_change(htb_config: &str) -> bool {
--        let prompt_change = fs::read_to_string(htb_config).expect("Failed to read htconfig.");
--
--        let change_prompt = prompt_change.lines()
--            .find(|line| line.starts_with("prompt_change="))
--            .map(|line| line.split('=').nth(1).unwrap_or_default())
--            .unwrap_or_default();
--
--        // Convert the change_prompt string to a bool
--        
--        match change_prompt {
--            "true" => true,
--            "false" => false,
--            _ => {
--                // Handle other cases if needed, e.g., return a default value
--                false
--            }
--        }
--    }
- }
-\ No newline at end of file
---- a/src/utils.rs	2025-08-25 13:03:34.500525470 +0200
-+++ b/src/utils.rs	2025-08-25 13:09:31.055654489 +0200
-@@ -7,7 +7,6 @@
- use crate::types::*;
- use crate::vpn::*;
- use pnet::datalink;
--use regex::Regex;
- use reqwest::Client;
- use std::fs;
- use std::net::IpAddr;
-@@ -25,96 +24,6 @@
-     }
- }
- 
--pub fn change_shell(machine_info: &mut PlayingMachine, user_info: &mut PlayingUser) {
--    let result = std::env::var("SHELL").unwrap_or_default();
--    let mut file_bak = String::new();
--    let mut file = String::new();
--    let mut prompt = String::new();
--    let mut prompt_field = "";
--
--    if result.contains("bash") {
--        file_bak = format!("{}/.bashrc.htb.bak", std::env::var("HOME").unwrap_or_default());
--        file = format!("{}/.bashrc", std::env::var("HOME").unwrap_or_default());
--        prompt = format!(
--            "PS1=\"\\e[32m\\]┌──[Target:{}🚀🌐IP:{}🔥\\e[34m\\]Attacker:{}📡IP:{}\\e[32m\\]🏅Prize:{} points]\\n└──╼[👾]\\\\[\\e[36m\\]\\$(pwd) $ \\[\\e[0m\\]\"",
--            machine_info.machine.name,
--            machine_info.ip,
--            user_info.user.name,
--            get_interface_ip("tun0").expect("Error on getting tun0 IP address"),
--            machine_info.machine.points
--        );
--        prompt_field = "PS1=.*";
--    } else if result.contains("fish") {
--        file_bak = format!("{}/.config/fish/functions/fish_prompt.fish.htb.bak", std::env::var("HOME").unwrap_or_default());
--        file = format!("{}/.config/fish/functions/fish_prompt.fish", std::env::var("HOME").unwrap_or_default());
--        prompt = format!(
--            r#"function fish_prompt
--    set_color 00ff00
--    echo -n "┌──[Target:{}🚀🌐IP:{}"
--    set_color ff00d7
--    echo -n "🔥Attacker:{}📡IP:{}"
--    set_color 00ff00
--    echo "🏅Prize:{} points]"
--    set_color 00ff00
--    echo -n "└──╼[👾]"
--    set_color 00ffff
--    echo (pwd) '$' (set_color normal)
--end"#,
--            machine_info.machine.name,
--            machine_info.ip,
--            user_info.user.name,
--            get_interface_ip("tun0").expect("Error on getting tun0 IP address"),
--            machine_info.machine.points
--        );
--    } else if result.contains("zsh") {
--        file_bak = format!("{}/.zshrc.htb.bak", std::env::var("HOME").unwrap_or_default());
--        file = format!("{}/.zshrc", std::env::var("HOME").unwrap_or_default());
--        prompt = format!(
--            "PROMPT=\"%F{{46}}┌──[Target:{}🚀🌐IP:{}🔥%F{{201}}Attacker:{}📡IP:{}%F{{46}}🏅Prize:{} points]\"$'\\n'\"└──╼[👾]%F{{44}}%~ $%f \"" ,
--            machine_info.machine.name,
--            machine_info.ip,
--            user_info.user.name,
--            get_interface_ip("tun0").expect("Error on getting tun0 IP address"),
--            machine_info.machine.points
--        );
--        prompt_field = "PROMPT=.*";
--    }
--
--    if !std::path::Path::new(&file_bak).exists() {
--        std::fs::copy(&file, &file_bak).unwrap_or_default();
--    }
--    
--    if result.contains("bash") || result.contains("zsh") {
--        let file_content = std::fs::read_to_string(&file).unwrap_or_default();
--        let regex = Regex::new(prompt_field).unwrap();
--        let new_file_content = regex.replace_all(&file_content, prompt);
--        std::fs::write(&file, new_file_content.as_ref()).unwrap_or_default();
--    } else if result.contains("fish") {
--        std::fs::write(&file, &prompt).unwrap_or_default();
--    }
--}
--
--pub fn restore_shell() {
--    let result = env::var("SHELL").unwrap_or_default();
--    let mut file_bak = String::new();
--    let mut file = String::new();
--
--    if result.contains("bash") {
--        file_bak = format!("{}/.bashrc.htb.bak", env::var("HOME").unwrap());
--        file = format!("{}/.bashrc", env::var("HOME").unwrap());
--    } else if result.contains("fish") {
--        file_bak = format!("{}/.config/fish/functions/fish_prompt.fish.htb.bak", env::var("HOME").unwrap());
--        file = format!("{}/.config/fish/functions/fish_prompt.fish", env::var("HOME").unwrap());
--    } else if result.contains("zsh") {
--        file_bak = format!("{}/.zshrc.htb.bak", env::var("HOME").unwrap());
--        file = format!("{}/.zshrc", env::var("HOME").unwrap());
--    }
--    if fs::metadata(&file).is_ok() && std::path::Path::new(&file_bak).exists() {
--        //Restore the prompt file from the backup
--        fs::copy(&file_bak, &file).expect("Failed to copy file");
--    }
--}
--
- pub fn display_target_info(machine_info: &PlayingMachine, user_info: &PlayingUser) {
-     println!();
-     println!("{BYELLOW}Our secret agent gathered some information about the target:{RESET}");
-@@ -196,7 +105,7 @@
-     println!("Play Hack The Box machines directly on your system.");
-     println!();
-     std::thread::sleep(std::time::Duration::from_secs(2)); //Showing the description for some secs before showing the help message
--    println!("{} [-h] [-a] [-f] [-k] <set|reset|delete> [-m] <machine-name> [-l] <free|retired|starting> [-p] <true|false> [-r] [-s] [-u] [-v] <vpn-name>", env::args().next().unwrap());
-+    println!("{} [-h] [-a] [-f] [-k] <set|reset|delete> [-m] <machine-name> [-l] <free|retired|starting> [-r] [-s] [-u] [-v] <vpn-name>", env::args().next().unwrap());
-     println!();
-     println!("Options:");
-     println!("-a                            Print information about the current active machine.");
-@@ -205,7 +114,6 @@
-     println!("-k <set|reset|delete>         Set, reset or delete the Hack The Box App Key.");
-     println!("-m <machine-name>             Specify the machine name to play.");
-     println!("-l <free|retired|starting>    List free, retired or starting point machines.");
--    println!("-p <true|false>               Set if the shell prompt should be changed.");
-     println!("-r                            Reset the playing machine.");
-     println!("-s                            Stop the playing machine.");
-     println!("-u                            Update free machines in the Red Team menu.");
diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
index c01c7499060c..1932afbaafb9 100644
--- a/pkgs/by-name/ht/htb-toolkit/package.nix
+++ b/pkgs/by-name/ht/htb-toolkit/package.nix
@@ -14,25 +14,20 @@
   killall,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "htb-toolkit";
-  version = "0-unstable-2025-12-19";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
-    owner = "D3vil0p3r";
+    owner = "Athena-OS";
     repo = "htb-toolkit";
     # https://github.com/D3vil0p3r/htb-toolkit/issues/3
-    rev = "4f1c6bded11d8c907c951fcbe63f1fc44568a9f9";
-    hash = "sha256-pkZ5KVSgtrWfXhJ3knmyOIArIjyAjMmm5WcrrB2pCKY=";
+    tag = finalAttrs.version;
+    hash = "sha256-i+/gAWtGCIKYJlrS9bolQOy9LDJgMapH6xHmFci5pO0=";
   };
 
   cargoHash = "sha256-ReEe8pyW66GXIPwAy6IKsFEAUjxHmzw5mj21i/h4quQ=";
 
-  # Patch to disable prompt change of the shell when a target machine is run. Needed due to Nix declarative nature
-  patches = [
-    ./disable-shell-prompt-change.patch
-  ];
-
   nativeBuildInputs = [
     pkg-config
   ];
@@ -53,6 +48,8 @@ rustPlatform.buildRustPackage {
     substituteInPlace src/vpn.rs \
       --replace-fail "arg(\"openvpn\")" "arg(\"${openvpn}/bin/openvpn\")" \
       --replace-fail "arg(\"killall\")" "arg(\"${killall}/bin/killall\")"
+    substituteInPlace src/main.rs \
+      --replace-fail 'prompt_change=true' 'prompt_change=false'
   '';
 
   passthru.updateScript = unstableGitUpdater { };
@@ -60,9 +57,9 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Play Hack The Box directly on your system";
     mainProgram = "htb-toolkit";
-    homepage = "https://github.com/D3vil0p3r/htb-toolkit";
-    maintainers = [ ];
+    homepage = "https://github.com/Athena-OS/htb-toolkit";
+    maintainers = with lib.maintainers; [ d3vil0p3r ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
   };
-}
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7b7d0031faba..984f2e1cd26b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1195,7 +1195,6 @@ mapAliases {
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-  htb-toolkit = throw "'htb-toolkit' has been removed as its upstream repository was deleted."; # Added 2026-09-04
   hterm = throw "'hterm' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-13
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   httperf = throw "'httperf' has been removed as it was unmaintained and broken"; # Added 2026-05-04

From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdudess: drop
Date: Mon, 14 Sep 2026 06:20:33 +0000
Message-ID: <563002.rc4002655751@nixpkgs.nixlore.dev>
In-Reply-To: <563002.rc4002599053@nixpkgs.nixlore.dev>
References: <563002@nixpkgs.nixlore.dev> <563002.rc4002599053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563002#discussion_r4002655751
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -375,6 +375,7 @@ mapAliases {
>    av-98 = throw "'av-98' has been removed because it has been broken since at least November 2024."; # Added 2025-10-03
>    avocode = throw "'avocode' has been removed as it was sunset in October 2023"; # Added 2026-05-27
>    avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
> +  avrdudess = throw "'avrdudess' has been removed as it was broken and relies on gtk2"; # Added 2026-09-13

On master (which i just now updated) I get this (which results in the window not showing/instantly dying)
```
Unhandled Exception:
System.ArgumentOutOfRangeException: Length cannot be less than zero.
Parameter name: length
  at System.String.Substring (System.Int32 startIndex, System.Int32 length) [0x00031] in <76b123c9292d4f26ba7062954af35fd2>:0 
  at avrdudess.Avrdude.getVersion () [0x00051] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
  at avrdudess.Avrdude.load () [0x00016] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
  at avrdudess.Form1.Form1_Shown (System.Object sender, System.EventArgs e) [0x0003e] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
  at System.Windows.Forms.Form.OnShown (System.EventArgs e) [0x00019] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Form.SetVisibleCore (System.Boolean value) [0x0013d] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Control.set_Visible (System.Boolean value) [0x00009] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at (wrapper remoting-invoke-with-check) System.Windows.Forms.Control.set_Visible(bool)
  at System.Windows.Forms.Application.RunLoop (System.Boolean Modal, System.Windows.Forms.ApplicationContext context) [0x00059] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.ApplicationContext context) [0x00011] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.Form mainForm) [0x00006] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at avrdudess.Program.Main (System.String[] args) [0x00011] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
[ERROR] FATAL UNHANDLED EXCEPTION: System.ArgumentOutOfRangeException: Length cannot be less than zero.
Parameter name: length
  at System.String.Substring (System.Int32 startIndex, System.Int32 length) [0x00031] in <76b123c9292d4f26ba7062954af35fd2>:0 
  at avrdudess.Avrdude.getVersion () [0x00051] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
  at avrdudess.Avrdude.load () [0x00016] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
  at avrdudess.Form1.Form1_Shown (System.Object sender, System.EventArgs e) [0x0003e] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
  at System.Windows.Forms.Form.OnShown (System.EventArgs e) [0x00019] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Form.SetVisibleCore (System.Boolean value) [0x0013d] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Control.set_Visible (System.Boolean value) [0x00009] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at (wrapper remoting-invoke-with-check) System.Windows.Forms.Control.set_Visible(bool)
  at System.Windows.Forms.Application.RunLoop (System.Boolean Modal, System.Windows.Forms.ApplicationContext context) [0x00059] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.ApplicationContext context) [0x00011] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.Form mainForm) [0x00006] in <ad5f864fcd0846e8a873818ba8efb059>:0 
  at avrdudess.Program.Main (System.String[] args) [0x00011] in <b74899381a764b5098cb9b8e5fdef0cd>:0 
```
trying to run `./result/bin/avrdudess` after a nix-build. I can remove the broken bit if you think it's unrelated though (also I don't use this myself, so maybe something has gone wrong)

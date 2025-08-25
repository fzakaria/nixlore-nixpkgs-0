From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkeyboard-config: option `fkeys:basic_13-24` does not work
Date: Mon, 25 Aug 2025 21:14:52 +0000
Message-ID: <436730.c3221769316@nixpkgs.nixlore.dev>
In-Reply-To: <436730@nixpkgs.nixlore.dev>
References: <436730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436730#issuecomment-3221769316
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the option seems to work for me.
are you sure that is not a hyprland config error on your end?
do other xkb options like `altwin:swap_lalt_lwin` work for you?

### details

i'm on sway and i enable and disable `fkeys:basic_13-24` with
```sh
# enable
swaymsg input type:keyboard xkb_options fkeys:basic_13-24
# disable (reload config discarding manual changes)
swaymsg reload
```
what fkeys:basic_13-24 basically does is add this to your keyboard config (from here https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/merge_requests/726/diffs)
```
partial alphanumeric_keys
xkb_symbols "basic_13-24" {
    key <FK13> { [ F13 ] };
    key <FK14> { [ F14 ] };
    key <FK15> { [ F15 ] };
    key <FK16> { [ F16 ] };
    key <FK17> { [ F17 ] };
    key <FK18> { [ F18 ] };
    key <FK19> { [ F19 ] };
    key <FK20> { [ F20 ] };
    key <FK21> { [ F21 ] };
    key <FK22> { [ F22 ] };
    key <FK23> { [ F23 ] };
    key <FK24> { [ F24 ] };
};
```
using `xkbcomp $DISPLAY -` to print my whole keyboard layout, i see that the following keycodes are FK13-24 (probably same as for you):
```
<FK13> = 191;
<FK14> = 192;
<FK15> = 193;
<FK16> = 194;
<FK17> = 195;
<FK18> = 196;
<FK19> = 197;
<FK20> = 198;
<FK21> = 199;
<FK22> = 200;
<FK23> = 201;
<FK24> = 202;
```
I press the keys using e.g. `ydotool key 183:{1,0}` (191-8=183 because idk thats how ydotool works):

Through wev i see:

having `fkeys:basic_13-24` disabled maps 191 = \<FK13\> to XF86Tools:
```
[14:     wl_keyboard] key: serial: 10237; time: 2709304; key: 191; state: 1 (pressed)
                      sym: XF86Tools    (269025153), utf8: ''
[14:     wl_keyboard] key: serial: 10238; time: 2709318; key: 191; state: 0 (released)
                      sym: XF86Tools    (269025153), utf8: ''
```
having `fkeys:basic_13-27` enabled maps 191 = \<FK13\> to F13:
```
[14:     wl_keyboard] key: serial: 10771; time: 2789794; key: 191; state: 1 (pressed)
                      sym: F13          (65482), utf8: ''
[14:     wl_keyboard] key: serial: 10772; time: 2789807; key: 191; state: 0 (released)
                      sym: F13          (65482), utf8: ''
```
that is the expected behaviour

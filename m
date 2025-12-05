From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname-debian: domainname returns "(none)"
Date: Fri, 05 Dec 2025 08:10:01 +0000
Message-ID: <467857.c3615738775@nixpkgs.nixlore.dev>
In-Reply-To: <467857@nixpkgs.nixlore.dev>
References: <467857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467857#issuecomment-3615738775
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a bit of context, as new NixOS versions were released and changing behavior of `domainname` and `hostname -f`, I have been doing a little dance of switching back and forth the 2 following lines in my prompt:

- `\$(hostname).\$(domainname)` (original)
- `\$(hostname -f)` (with nixos-21.05)
- `\$(hostname).\$(domainname)` (I think following nixos-21.11)
- now need to change again with nixos-25.11

But fair enough, I did not read the documentation properly.

I may be better off by building my prompt with a nix variable:

```nix
programs.bash.promptInit = ''
  # Provide a nice prompt if the terminal supports it.
  if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
    PROMPT_COLOR="1;31m"
    ((UID)) && PROMPT_COLOR="1;32m"
    if [ -n "$INSIDE_EMACS" ]; then
      # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
      PS1="\n\[\033[$PROMPT_COLOR\][\u@${myFQDN}:\w]\\$\[\033[0m\] "
    else
      PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@${myFQDN}: \w\a\]\u@${myFQDN}:\w]\\$\[\033[0m\] "
    fi
    if test "$TERM" = "xterm"; then
      PS1="\[\033]2;${myFQDN}:\u:\w\007\]$PS1"
    fi
  fi
'';
```

rather than:

```nix
programs.bash.promptInit = ''
  # Provide a nice prompt if the terminal supports it.
  if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
    PROMPT_COLOR="1;31m"
    ((UID)) && PROMPT_COLOR="1;32m"
    if [ -n "$INSIDE_EMACS" ]; then
      # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
      PS1="\n\[\033[$PROMPT_COLOR\][\u@\$(hostname --fqdn):\w]\\$\[\033[0m\] "
    else
      PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\$(hostname --fqdn): \w\a\]\u@\$(hostname --fqdn):\w]\\$\[\033[0m\] "
    fi
    if test "$TERM" = "xterm"; then
      PS1="\[\033]2;\$(hostname --fqdn):\u:\w\007\]$PS1"
    fi
  fi
'';
```

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpc: 1.3.1 -> 1.4.0
Date: Fri, 17 Apr 2026 21:30:09 +0000
Message-ID: <504502.c4271420294@nixpkgs.nixlore.dev>
In-Reply-To: <504502@nixpkgs.nixlore.dev>
References: <504502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504502#issuecomment-4271420294
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that's exactly it. I see you have already submitted one in https://gitlab.gnome.org/GNOME/gnome-calculator/-/merge_requests/457 . Well done! I think it's a very reasonable workaround.

I also finally managed to wrote a reproducer for vanilla `mpc`.
```c
// cat bug.c
#include <stdio.h>

#include <mpc.h>
#include <mpfr.h>

int main(){
  // calculate sqrt(-1) as mpc_pow_fr(-1.0.5)
  // expect 'i', got '-i' on mpc-1.4.0

  // v = -1-0i
  mpc_t t;
  mpc_init3(t, 1000, 1000);
  mpc_set_si_si(t, 1, 0, MPC_RNDNN);
  mpc_t v;
  mpc_init3(v, 1000, 1000);
  mpc_mul_si(v, t, -1, MPC_RNDNN);

  // d = 0.5
  mpfr_t p;
  mpfr_t q;
  mpfr_init2(p, 1000);
  mpfr_init2(q, 1000);
  mpfr_set_ui(q, 2, MPFR_RNDN);
  mpfr_ui_div(p, 1, q, MPFR_RNDN);

  // result = pow(v, d);
  mpc_t result;
  mpc_init3(result, 1000, 1000);
  mpc_pow_fr(result, v, p, MPC_RNDNN);
  //mpc_pow_fr(v, v, p, MPC_RNDNN);

  mpfr_clear(p);
  mpc_clear(v);

  // print imag
  mpfr_printf("imag: %.2Rf\n", mpc_imagref(result));

  // print full
  char * result_s = mpc_get_str(10, 2, result, MPC_RNDNN);
  //char * result_s = mpc_get_str(10, 2, v, MPC_RNDNN);
  printf("result = %s\n", result_s);
  mpc_free_str(result_s);

  mpc_clear(result);
}
```
The difference:
```
# mpc-1.3.1
imag: 1.00
result = (+0 1.0)

# mpc-1.4.0
imag: -1.00
result = (+0 -1.0)
```
I agree it's an unfortunate `gnome-calculator` bug and should be fixed there.

It feels like ideally `-1` should be parsed as a `-1+0i` literal by the `gnome-calculator`, But then `Sqrt ((-1) * 1)` vs `Sqrt (1 * (-1))` might yield different results. Which sounds even worse /o\

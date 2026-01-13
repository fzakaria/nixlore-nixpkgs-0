From: "johanbrk" <johanbrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: j
Date: Tue, 13 Jan 2026 22:19:35 +0000
Message-ID: <479840.c3746817478@nixpkgs.nixlore.dev>
In-Reply-To: <479840@nixpkgs.nixlore.dev>
References: <479840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479840#issuecomment-3746817478
X-GitHub-Login: johanbrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked a little bit more into the logs and I think the following errors are relevant since most of the errors have the same theme of relating to function calls:
`../../../../jsrc/viavx.c: In function 'jtless':
../../../../jsrc/j.h:1547:129: error: too many arguments to function '(AD * (*)(void))&jtnotmatch'; expected 0, have 4
 1547 | #define IRS2COMMON(j,a,w,fs,l,r,f2,z) (jt->ranks=(RANK2T)(((((I)AR(a)-(l)>0)?(l):RMAX)<<RANKTX)+(((I)AR(w)-(r)>0)?(r):RMAX)),z=((AF)(f2))(j,(a),(w),(A)(fs)),jt->ra>
      |                                                                                                                                ~^~~~~~~~~
../../../../jsrc/j.h:1548:31: note: in expansion of macro 'IRS2COMMON'
 1548 | #define IRS2(a,w,fs,l,r,f2,z) IRS2COMMON(jt,a,w,fs,l,r,f2,z)
      |                               ^~~~~~~~~~
../../../../jsrc/viavx.c:1255:9: note: in expansion of macro 'IRS2'
 1255 |   }else{IRS2(a,w,0,wr,wr,jtnotmatch,x); RZ(x=jtrepeat(jtipx,x,a))  // ((x ~.@-:"yr) # x), inplaceable on the #
      |         ^~~~
../../../../jsrc/j.h:1547:129: error: function called through a non-compatible type [-Werror]
 1547 | #define IRS2COMMON(j,a,w,fs,l,r,f2,z) (jt->ranks=(RANK2T)(((((I)AR(a)-(l)>0)?(l):RMAX)<<RANKTX)+(((I)AR(w)-(r)>0)?(r):RMAX)),z=((AF)(f2))(j,(a),(w),(A)(fs)),jt->ra>
      |                                                                                                                                ~^~~~~~~~~`
